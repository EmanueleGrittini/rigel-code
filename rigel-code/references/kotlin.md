# Kotlin / Android / JVM

## Detection (KT.1)
`build.gradle.kts` or `build.gradle` with the Kotlin plugin marks the stack. `AndroidManifest.xml` (usually under `app/src/main/`) marks Android. Multi-module Gradle: identify the module you touch and scope Gradle tasks to it (`:app:test`, not everything).

## Verify-command resolution (KT.2)
Always the WRAPPER (`./gradlew`), never a global `gradle`. Resolve in this order; never add plugins to fill a gap — report the gap (G4).

| Gate | Command |
|---|---|
| build | `./gradlew -q build` (or `:module:build`) |
| test | `./gradlew -q test` (JVM unit tests) |
| lint | `./gradlew -q lint` on Android; `detekt`/`ktlintCheck` only if configured |

Android instrumented tests (`connectedAndroidTest`) need a device/emulator: IF none is available THEN run unit tests and state that instrumented verification was not performed (G4-style honesty).

## Pitfalls that mark junior/lazy output (KT.3)
- **KT.3.1** No `!!` non-null assertions: `?.`, `?:`, or `requireNotNull(x) { "message" }` with a real message. `!!` is the Kotlin signature of lazy code.
- **KT.3.2** Coroutines: never `GlobalScope`; use the lifecycle scope the project already uses (`viewModelScope`, `lifecycleScope`, injected scope). No blocking calls (`runBlocking`, IO) on the main dispatcher.
- **KT.3.3** State modeling with `sealed class`/`sealed interface` and `data class`, not string/int flags.
- **KT.3.4** Follow the project's architecture (ViewModel + Flow vs LiveData, Compose vs XML views); do not introduce the competing pattern alongside (R2.4).
- **KT.3.5** Android resources: strings, dimensions, and colors in resource files, not hardcoded literals in code or Compose functions when the project uses resources.

## Gate specifics (KT.4)
`scripts/gate.sh` runs `./gradlew -q test` automatically when an executable `gradlew` wrapper exists. Full `build`/`lint` on Android can be slow: run them scoped to the touched module.

## Official documentation (KT.5)
Consult BEFORE writing any call not verified in this session (R1.4); match the Kotlin/AGP versions pinned in the Gradle files.
- Kotlin language & coroutines: https://kotlinlang.org/docs
- Android: https://developer.android.com/docs
- Gradle: https://docs.gradle.org
