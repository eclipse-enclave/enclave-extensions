# temurin-25

Eclipse Temurin JDK 25 (LTS), installed at image build time from the
Adoptium apt repository. No downloads at sandbox runtime.

```
enclave --features +temurin-25
```

- **Path:** `/usr/lib/jvm/temurin-25`
- **JAVA_HOME:** set at start to the active `java` unless already set.
- **Several JDKs:** features can be combined (e.g. `+temurin-21,+temurin-25`).
  The default `java` is chosen by update-alternatives (usually the newest);
  switch with `export JAVA_HOME=/usr/lib/jvm/temurin-21 PATH=/usr/lib/jvm/temurin-21/bin:$PATH`.
- **Credentials:** none.
- **Egress:** only at build time (packages.adoptium.net). Maven/Gradle
  repositories are not allowlisted by this feature.
- **Persistence:** baked into the image; version updates need a rebuild.
- **Limitations:** requires a Debian/Ubuntu base image supported by Adoptium.
