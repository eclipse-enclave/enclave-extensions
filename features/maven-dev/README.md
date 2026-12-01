# maven-dev

Apache Maven 3.9.16, installed at image build time from archive.apache.org
(SHA-512 checked). Needs a JDK feature:

```bash
enclave features add eclipse-enclave/enclave-extensions --name jdk-temurin-25
enclave features add eclipse-enclave/enclave-extensions --name maven-dev
enclave --features +jdk-temurin-25,+maven-dev
```

- **Credentials:** none. Private repositories / `settings.xml` with
  passwords are not covered.
- **Egress (runtime):** `repo.maven.apache.org`, `repo1.maven.org`.
  Other repositories (company Nexus/Artifactory, JitPack, Google …) must be
  added to the allowlist in your own config.
- **Persistence:** the local repository `~/.m2/repository` is the
  per-project cache `m2`. `~/.m2/settings.xml` is not cached.
  `--no-cache` starts empty, `enclave cleanup --keep cache` keeps it.
- **Maven Wrapper:** `./mvnw` works if the wrapper distribution can be
  downloaded from Maven Central (allowed) – otherwise use `mvn`.
- **Limitations:** a project setting `-Dmaven.repo.local` bypasses the
  cache. Version bump = edit `MAVEN_VERSION` and rebuild.
