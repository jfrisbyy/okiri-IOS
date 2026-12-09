// swift-tools-version: 6.2
//
// Linux test harness for the Okiri Kids engine (ios/OkiriKids/Engine) and its tests
// (ios/OkiriKidsTests). `run.sh` copies the files listed in kids-engine-files.txt and every
// test file into a scratch copy of this package and runs `swift test` there, in Docker.
//
// The settings mirror the Xcode project, as ios/tools/linuxbuild does for the adult app:
//   app target   Swift 5 mode, default MainActor isolation, approachable concurrency,
//                MemberImportVisibility
//   test target  the same, WITHOUT default MainActor isolation (suites are explicit
//                `@MainActor struct`s)
// No shims: Engine/ is Foundation-only, so anything that needs one is a bug in Engine/.
import PackageDescription

let approachable: [SwiftSetting] = [
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("InferIsolatedConformances"),
]

let package = Package(
    name: "OkiriKidsHarness",
    targets: [
        .target(
            name: "OkiriKids",
            path: "Sources/OkiriKids",
            swiftSettings: approachable + [.defaultIsolation(MainActor.self)]
        ),
        .testTarget(
            name: "OkiriKidsTests",
            dependencies: ["OkiriKids"],
            path: "Tests/OkiriKidsTests",
            swiftSettings: approachable
        ),
    ],
    swiftLanguageModes: [.v5]
)
