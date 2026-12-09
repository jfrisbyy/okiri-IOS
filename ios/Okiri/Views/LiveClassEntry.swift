import Foundation
import SwiftUI
import Supabase

struct LiveClassInvitation: View {
    private let scope: LiveClassScope
    private let title: String
    private let grant: WorkspaceGrant
    private let expiresAt: Date
    private let showsCountdown: Bool

    init(membership: FeedClassMembership, grant: WorkspaceGrant) {
        scope = LiveClassScope(accountID: membership.accountID, classID: membership.classID,
                               target: membership.target, role: .student)
        title = membership.title
        self.grant = grant
        expiresAt = membership.permits(grant) ? min(membership.expiresAt, grant.expiresAt) : .distantPast
        showsCountdown = true
    }

    #if OKIRI_KIDS_WORKSPACES
    /// The Kids shell supplies its current independently verified class grant.
    init?(kidsGrant: WorkspaceGrant, title: String) {
        guard case .classroom(let classID) = kidsGrant.origin.workspace,
              kidsGrant.role == .student, kidsGrant.grantID != nil,
              kidsGrant.ageTier == .child || kidsGrant.ageTier == .teen,
              kidsGrant.expiresAt > Date() else { return nil }
        scope = LiveClassScope(accountID: kidsGrant.origin.accountID, classID: classID,
                               target: kidsGrant.origin.language, role: .student)
        self.title = title
        grant = kidsGrant
        expiresAt = kidsGrant.expiresAt
        showsCountdown = kidsGrant.ageTier != .child
    }
    #endif

    @Environment(\.scenePhase) private var scenePhase
    @State private var availableSession: LiveSessionRoute?
    @State private var joinedSession: LiveSessionRoute?

    var body: some View {
        Group {
            if let availableSession, scenePhase == .active {
                Button {
                    joinedSession = availableSession
                } label: {
                    Label("Join live class", systemImage: "dot.radiowaves.left.and.right")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.horizontal, 24)
                .padding(.vertical, 8)
                .background(.regularMaterial)
                .accessibilityIdentifier("live-class-join")
            }
        }
        .task(id: InvitationActivity(active: scenePhase == .active, joined: joinedSession != nil, grant: grant)) {
            availableSession = nil
            if scenePhase != .active { joinedSession = nil }
            else if joinedSession == nil { await watchForInvitation() }
        }
        .fullScreenCover(item: $joinedSession) { route in
            LiveClassRoom(scope: route.scope, sessionID: route.id, title: route.title,
                          showsCountdown: showsCountdown)
        }
    }

    private struct InvitationActivity: Equatable {
        let active: Bool
        let joined: Bool
        let grant: WorkspaceGrant
    }

    private func watchForInvitation() async {
        while !Task.isCancelled && expiresAt > Date() {
            do {
                let snapshot = try await LiveClassClient().snapshot(scope)
                guard !Task.isCancelled else { return }
                if scope.permits(snapshot), let id = snapshot.sessionID,
                   snapshot.phase != .ended && snapshot.phase != .idle {
                    availableSession = LiveSessionRoute(id: id, scope: scope, title: title)
                } else {
                    availableSession = nil
                    joinedSession = nil
                }
            } catch LiveClassClient.Failure.access {
                if !Task.isCancelled {
                    availableSession = nil
                    joinedSession = nil
                }
                return
            } catch {
                guard !Task.isCancelled else { return }
                availableSession = nil
            }
            try? await Task.sleep(for: .seconds(2))
        }
        if !Task.isCancelled {
            availableSession = nil
            joinedSession = nil
        }
    }
}

private struct LiveSessionRoute: Identifiable {
    let id: UUID
    let scope: LiveClassScope
    let title: String
}

/// A separate route for staff. Its class directory and every active session are authorized by the live service.
struct LiveClassStaffEntry: View {
    let accountID: UUID
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var classes: [LiveClassListing] = []
    @State private var selectedClass: LiveClassListing?
    @State private var host: LiveSessionRoute?
    @State private var pendingHost: LiveSessionRoute?
    @State private var loading = true
    @State private var needsVerification = false
    @State private var notice: String?
    @State private var code = ""
    @State private var reload = UUID()
    @State private var verification: UUID?
    @State private var startRequest: LiveClassClient.Request?

    var body: some View {
        NavigationStack {
            List {
                if loading { ProgressView("Checking staff access") }
                if let notice { Text(notice).foregroundStyle(.secondary) }
                if needsVerification {
                    SecureField("Authenticator code", text: $code)
                        .keyboardType(.numberPad)
                        .textContentType(.oneTimeCode)
                    Button("Verify staff sign-in") { verification = UUID() }
                        .disabled(code.count != 6 || loading)
                }
                ForEach(classes) { classroom in
                    Button {
                        startRequest = nil
                        selectedClass = classroom
                    } label: {
                        VStack(alignment: .leading) {
                            Text(classroom.name)
                            Text(classroom.sessionID == nil ? "Start live" : "Resume live")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                Button("Refresh classes") { reload = UUID() }
            }
            .navigationTitle("Teach live")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Back") { dismiss() } }
            }
            .sheet(item: $selectedClass, onDismiss: {
                if let pendingHost {
                    host = pendingHost
                    self.pendingHost = nil
                } else {
                    reload = UUID()
                }
            }) { classroom in
                let scope = LiveClassScope(accountID: accountID, classID: classroom.id,
                                           target: classroom.targetLanguage, role: .host)
                if let id = classroom.sessionID {
                    LiveClassRoom(scope: scope, sessionID: id, title: classroom.name)
                } else {
                    LiveClassPlanEditor(title: classroom.name) { steps, scoring, board in
                        await start(scope: scope, title: classroom.name, steps: steps, scoring: scoring, board: board)
                    }
                }
            }
            .fullScreenCover(item: $host, onDismiss: { reload = UUID() }) { route in
                LiveClassRoom(scope: route.scope, sessionID: route.id, title: route.title)
            }
        }
        .task(id: reload) { if scenePhase == .active { await loadClasses() } }
        .task(id: verification) { if verification != nil { await verify() } }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { reload = UUID() }
            else { classes = [] }
        }
    }

    private func loadClasses() async {
        loading = true
        defer { loading = false }
        needsVerification = false
        notice = nil
        do {
            let rows = try await LiveClassClient().classes(accountID: accountID)
            guard !Task.isCancelled, scenePhase == .active else { return }
            classes = rows.filter { ["host", "teacher", "co_teacher"].contains($0.role) }
            if classes.isEmpty {
                notice = "No classes are available with your current staff access."
                needsVerification = true
            }
        } catch LiveClassClient.Failure.access {
            guard !Task.isCancelled else { return }
            classes = []
            needsVerification = true
            notice = "Staff access requires your school account and current verification."
        } catch {
            guard !Task.isCancelled else { return }
            classes = []
            notice = "Couldn’t check staff access. Refresh to try again."
        }
    }

    private func verify() async {
        let submittedCode = code
        code = ""
        guard submittedCode.count == 6, submittedCode.allSatisfy({ $0.isASCII && $0.isNumber }),
              let auth = SupabaseManager.client?.auth,
              let token = await SupabaseManager.accessToken(),
              AIConsentPolicy.userId(fromAccessToken: token) == accountID.uuidString.lowercased() else { return }
        loading = true
        defer { loading = false }
        do {
            guard let factor = try await auth.mfa.listFactors().totp.first else {
                notice = "Set up an authenticator in your school’s staff sign-in before hosting on this phone."
                return
            }
            _ = try await auth.mfa.challengeAndVerify(params: .init(factorId: factor.id, code: submittedCode))
            guard !Task.isCancelled else { return }
            await loadClasses()
        } catch {
            if !Task.isCancelled { notice = "The code couldn’t be verified. Use a fresh code from your authenticator." }
        }
    }

    private func start(scope: LiveClassScope, title: String, steps: [LiveClassDraftStep],
                       scoring: String, board: String) async -> String? {
        let request = startRequest ?? LiveClassClient.Request(operation: "start", classID: scope.classID,
            commandID: UUID(), steps: steps.map(\.submission), scoring: scoring, board: board)
        startRequest = request
        do {
            let snapshot = try await LiveClassClient().transition(request, scope: scope)
            guard !Task.isCancelled, scenePhase == .active, scope.permits(snapshot),
                  let sessionID = snapshot.sessionID else { return "Couldn’t confirm the session." }
            startRequest = nil
            pendingHost = LiveSessionRoute(id: sessionID, scope: scope, title: title)
            selectedClass = nil
            return nil
        } catch LiveClassClient.Failure.access {
            startRequest = nil
            return "Staff access expired. Return to the class list and verify your sign-in."
        } catch LiveClassClient.Failure.conflict {
            startRequest = nil
            return "This class already has a session. Return to the class list to resume it."
        } catch LiveClassClient.Failure.invalid {
            startRequest = nil
            return "The activity plan could not be used. Return to the class list to check its options or approved source."
        } catch {
            if let active = try? await LiveClassClient().snapshot(scope), scope.permits(active),
               let sessionID = active.sessionID, active.phase != .ended, !Task.isCancelled,
               scenePhase == .active {
                startRequest = nil
                pendingHost = LiveSessionRoute(id: sessionID, scope: scope, title: title)
                selectedClass = nil
                return nil
            }
            return "Couldn’t confirm the session. Retry to check the same start request."
        }
    }
}

private struct LiveClassPlanEditor: View {
    let title: String
    let start: ([LiveClassDraftStep], String, String) async -> String?
    @Environment(\.dismiss) private var dismiss
    @State private var steps = [LiveClassDraftStep()]
    @State private var scoring = "accuracy"
    @State private var board = "teams"
    @State private var preview = false
    @State private var submitting = false
    @State private var notice: String?
    @State private var attempt = UUID()

    private var ready: Bool {
        let exitCount = steps.filter { $0.kind == .exit }.count
        return !steps.isEmpty && steps.allSatisfy(\.ready)
            && (exitCount == 0 || (exitCount == 3 && steps.suffix(3).allSatisfy { $0.kind == .exit }))
    }

    var body: some View {
        NavigationStack {
            Form {
                if preview {
                    ForEach(steps) { step in
                        Section(step.kind.title) {
                            if step.kind == .card {
                                Text("Approved edition: \(step.sourceID ?? "")")
                                Text("Revision: \(step.sourceRevision ?? "")")
                            } else {
                                Text(step.prompt)
                                ForEach(step.options) { option in
                                    Text(option.id == step.correctOptionID && step.kind.checksAnswer
                                         ? "\(option.text) · Correct" : option.text)
                                }
                            }
                        }
                    }
                    if let notice { Text(notice).foregroundStyle(.secondary) }
                    Button(submitting ? "Starting…" : "Start live class") {
                        submitting = true
                        attempt = UUID()
                    }
                    .disabled(submitting)
                    if notice == nil {
                        Button("Back to editing") { preview = false }.disabled(submitting)
                    }
                } else {
                    ForEach($steps) { $step in
                        editor($step)
                    }
                    if steps.count < 12 {
                        Button("Add activity") { steps.append(LiveClassDraftStep()) }
                    }
                    Picker("Scoring", selection: $scoring) {
                        Text("Accuracy only").tag("accuracy")
                        Text("Accuracy and speed").tag("speed")
                    }
                    Picker("Scoreboard", selection: $board) {
                        Text("Teams").tag("teams")
                        Text("Individual, where permitted").tag("individual")
                        Text("Off").tag("off")
                    }
                    Button("Preview activities") { preview = true }.disabled(!ready)
                    if steps.contains(where: { $0.kind == .exit }) {
                        Text("Place three exit-ticket questions at the end of the plan.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Back") { dismiss() }.disabled(submitting)
                }
            }
        }
        .interactiveDismissDisabled(submitting)
        .task(id: attempt) {
            guard submitting else { return }
            notice = await start(steps, scoring, board)
            submitting = false
        }
    }

    private struct QuestionRevision: Equatable {
        let kind: LiveClassKind
        let prompt: String
        let options: [LiveClassOption]
        let correctOptionID: String?

        init(_ step: LiveClassDraftStep) {
            kind = step.kind
            prompt = step.prompt
            options = step.options
            correctOptionID = step.correctOptionID
        }
    }

    @ViewBuilder private func editor(_ step: Binding<LiveClassDraftStep>) -> some View {
        Section("Activity") {
            Picker("Activity type", selection: step.kind) {
                ForEach(LiveClassKind.allCases) { Text($0.title).tag($0) }
            }
            if step.wrappedValue.kind == .card {
                TextField("Approved source ID", text: Binding(
                    get: { step.wrappedValue.sourceID ?? "" },
                    set: { step.wrappedValue.sourceID = $0 }
                ))
                TextField("Source revision", text: Binding(
                    get: { step.wrappedValue.sourceRevision ?? "" },
                    set: { step.wrappedValue.sourceRevision = $0 }
                ))
            } else {
                TextField("Prompt", text: step.prompt, axis: .vertical)
                ForEach(step.options) { option in
                    TextField("Answer option", text: option.text)
                }
                if step.wrappedValue.options.count < 4 {
                    Button("Add option") { step.wrappedValue.options.append(LiveClassOption(text: "")) }
                }
                if step.wrappedValue.options.count > 2 {
                    Button("Remove last option") { step.wrappedValue.options.removeLast() }
                }
                if step.wrappedValue.kind.checksAnswer {
                    Picker("Correct answer", selection: step.correctOptionID) {
                        Text("Choose an answer").tag(nil as String?)
                        ForEach(step.wrappedValue.options) { option in
                            Text(option.text).tag(Optional(option.id))
                        }
                    }
                    Toggle("I’ve reviewed and approved this question", isOn: step.approved)
                }
                Stepper("Time limit: \(step.wrappedValue.seconds ?? 20) seconds", value: Binding(
                    get: { step.wrappedValue.seconds ?? 20 },
                    set: { step.wrappedValue.seconds = $0 }
                ), in: 10...180, step: 5)
            }
            if steps.count > 1 {
                Button("Remove activity", role: .destructive) {
                    steps.removeAll { $0.id == step.wrappedValue.id }
                }
            }
        }
        .onChange(of: QuestionRevision(step.wrappedValue)) { _, _ in
            step.wrappedValue.approved = false
        }
    }
}
