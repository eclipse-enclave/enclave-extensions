# gradle-dev

Gradle 9.9.0, installed at image build time from services.gradle.org
(SHA-256 checked). Needs a JDK feature:

```bash
enclave features add eclipse-enclave/enclave-extensions --name jdk-temurin-25
enclave features add eclipse-enclave/enclave-extensions --name gradle-dev
enclave --features +jdk-temurin-25,+gradle-dev
```

- **Credentials:** none.
- **Egress (runtime):** Maven Central, Gradle Plugin Portal
  (`plugins.gradle.org`, `plugins-artifacts.gradle.org`) and the wrapper
  download hosts (`services.gradle.org`, `downloads.gradle.org`).
  Google Maven (Android), JitPack or company repositories must be added
  in your own config.
- **Toolchains:** auto-download is switched off
  (`org.gradle.java.installations.auto-download=false` in
  `~/.gradle/gradle.properties`, written once at start). Toolchains
  resolve against the JDKs from the `jdk-temurin-*` features under `/usr/lib/jvm`
  – enable every version your build asks for.
- **Persistence:** `~/.gradle` is the per-project cache `gradle`
  (dependency cache, wrapper distributions, gradle.properties). `--no-cache` starts empty.
- **Gradle Wrapper:** `./gradlew` downloads its pinned distribution once
  per project into the cache (allowed). To avoid that, use `gradle`.
- **Limitations:** version bump = edit `GRADLE_VERSION` and rebuild.
