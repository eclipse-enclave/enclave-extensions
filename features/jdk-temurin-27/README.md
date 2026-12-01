# jdk-temurin-27

Eclipse Temurin JDK 27 (current non-LTS), installed at image build time from the
Adoptium apt repository. No downloads at sandbox runtime.

```bash
enclave features add eclipse-enclave/enclave-extensions --name jdk-temurin-27
enclave --features +jdk-temurin-27
```

- **Path:** `/usr/lib/jvm/temurin-27`
- **JAVA_HOME:** set at start to the active `java` unless already set.
- **Several JDKs:** features can be combined (e.g. `+temurin-25,+temurin-27`).
  The default `java` is chosen by update-alternatives (usually the newest);
  switch with `export JAVA_HOME=/usr/lib/jvm/temurin-27 PATH=/usr/lib/jvm/temurin-27/bin:$PATH`.
- **Credentials:** none.
- **Egress:** only at build time (packages.adoptium.net). Maven/Gradle
  repositories are not allowlisted by this feature.
- **Persistence:** baked into the image; version updates need a rebuild.
- **Limitations:** requires a Debian/Ubuntu base image supported by Adoptium.
  With `--network-log=requests` or `full`, Java does not trust the Enclave
  gateway CA (it ignores `SSL_CERT_FILE`), so HTTPS from Maven, Gradle, or other
  Java clients fails with `PKIX path building failed`.
