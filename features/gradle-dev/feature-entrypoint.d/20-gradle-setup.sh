# Sourced at sandbox start (after the cache is mounted).
# No toolchain downloads at runtime: Gradle should use the JDKs from the
# jdk-temurin-* features (auto-detected under /usr/lib/jvm).
if [ -n "${GRADLE_USER_HOME:-}" ] && [ -d "$GRADLE_USER_HOME" ] \
   && [ ! -f "$GRADLE_USER_HOME/gradle.properties" ]; then
  printf '%s\n' \
    '# written by enclave feature gradle-dev' \
    'org.gradle.java.installations.auto-download=false' \
    > "$GRADLE_USER_HOME/gradle.properties" 2>/dev/null || true
fi
if ! command -v java >/dev/null 2>&1; then
  echo "gradle-dev: no java found - enable a JDK, e.g. 'enclave --features +jdk-temurin-25,+gradle-dev'" >&2
fi
