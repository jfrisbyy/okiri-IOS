//
//  SpeechToText.swift
//  Okiri
//
//  Speech-to-text for short recorded clips through the `stt-proxy` function (no key in the app).
//  Every call resolves to a `TranscriptionOutcome`: the text, "nothing heard",
//  or a learner-facing `TalkServiceFailure` — never a silent nil. Callers check
//  `VoiceRecorder.availability` before recording so the no-key case is shown as
//  an explicit state rather than discovered after the learner has spoken.
//

import Foundation

enum SpeechToText {
    /// Transcription needs the key proxy (the ElevenLabs key lives on the server).
    nonisolated static var hasKey: Bool { ProxyClient.isAvailable }

    /// Transcribes the audio file at `fileURL`. `language` is an optional ISO-639
    /// code (e.g. "fra", "eng"); leave nil to auto-detect.
    static func transcribe(fileURL: URL, language: String? = nil) async -> TranscriptionOutcome {
        let journal = SpeakJournalTranscription.active
        if let journal {
            guard journal.isAuthorized(), !Task.isCancelled else { return .nothingHeard }
            journal.retainRecording(fileURL)
        }
        guard hasKey else { return .failed(.noKey) }
        let data: Data
        do {
            data = try SpeakJournalAudio.readForUpload(fileURL)
        } catch SpeakJournalAudio.Failure.tooLarge {
            return .failed(.recordingTooLarge)
        } catch {
            return .nothingHeard
        }
        guard !data.isEmpty else { return .nothingHeard }
        guard let url = ProxyClient.functionURL(Tuning.proxySTTFunction) else { return .failed(.serviceUnavailable) }

        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()
        func field(_ name: String, _ value: String) {
            body.append(Data("--\(boundary)\r\n".utf8))
            body.append(Data("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".utf8))
            body.append(Data("\(value)\r\n".utf8))
        }
        // The model (the current Scribe, scribe_v1 is deprecated) is chosen by the proxy, not the client.
        if let language, !language.isEmpty { field("language_code", language) }
        body.append(Data("--\(boundary)\r\n".utf8))
        body.append(Data("Content-Disposition: form-data; name=\"file\"; filename=\"speech.m4a\"\r\n".utf8))
        body.append(Data("Content-Type: audio/mp4\r\n\r\n".utf8))
        body.append(data)
        body.append(Data("\r\n".utf8))
        body.append(Data("--\(boundary)--\r\n".utf8))

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = Tuning.speechToTextTimeout
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpBody = body
        let expectedUser = journal?.origin.context.accountID
        if journal != nil, expectedUser == nil { return .failed(.noKey) }
        guard let signed = await ProxyClient.authorized(request, expectedUserID: expectedUser) else { return .failed(.noKey) }
        if let journal, !journal.permits(signed) { return .failed(.noKey) }
        request = signed

        let respData: Data
        let response: URLResponse
        do {
            (respData, response) = try await URLSession.shared.data(for: request)
        } catch {
            return .failed(TalkServiceFailure.classify(error))
        }
        if let http = response as? HTTPURLResponse, let failure = TalkServiceFailure.classify(statusCode: http.statusCode) {
            return .failed(failure)
        }
        guard let json = (try? JSONSerialization.jsonObject(with: respData)) as? [String: Any],
              let text = json["text"] as? String else {
            return .failed(.badResponse)
        }
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? .nothingHeard : .text(trimmed)
    }
}
