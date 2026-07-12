# Swift / iOS / macOS

## Detection (SW.1)
`Package.swift` marks a Swift Package Manager project. `*.xcodeproj` / `*.xcworkspace` marks an Xcode app project. SPM and Xcode builds are different pipelines — identify which one FIRST (R1.3).

## Verify-command resolution (SW.2)
Resolve in this order; never add tooling to fill a gap — report the gap (G4).

| Gate | SPM project | Xcode project |
|---|---|---|
| build | `swift build` | `xcodebuild -scheme <scheme> build` |
| test | `swift test` | `xcodebuild -scheme <scheme> test -destination '<dest>'` |
| lint | `swiftlint` only if `.swiftlint.yml` exists | same |

Never invent scheme or destination names: list them with `xcodebuild -list` and use what exists. IF Xcode tooling is unavailable on the machine THEN state that verification is partial — do not claim a green gate you could not run.

## Pitfalls that mark junior/lazy output (SW.3)
- **SW.3.1** No force unwrap `!` and no `try!` in production paths: `guard let` / `if let` / `??` with a real failure branch. A crash on nil is the Swift signature of lazy code.
- **SW.3.2** Closures capturing `self` in stored/escaping contexts use `[weak self]` (or a reasoned `[unowned self]`); retain cycles are silent leaks.
- **SW.3.3** UI updates on the main actor: `@MainActor` or `DispatchQueue.main` for anything touching views from async work.
- **SW.3.4** JSON via `Codable`, never hand-rolled dictionary digging.
- **SW.3.5** Default to `struct` (value semantics); reach for `class` only when identity or reference sharing is required by the design.
- **SW.3.6** Follow the project's concurrency model (async/await vs Combine vs GCD); do not introduce a second one alongside (R2.4).

## Gate specifics (SW.4)
`scripts/gate.sh` runs `swift test` automatically when `Package.swift` exists. Xcode projects need the manual `xcodebuild` path above.

## Official documentation (SW.5)
Consult BEFORE writing any call not verified in this session (R1.4); match the project's Swift/Xcode version.
- Swift language & SPM: https://www.swift.org/documentation
- API design guidelines: https://www.swift.org/documentation/api-design-guidelines
- Apple frameworks (UIKit, SwiftUI, Foundation): https://developer.apple.com/documentation
