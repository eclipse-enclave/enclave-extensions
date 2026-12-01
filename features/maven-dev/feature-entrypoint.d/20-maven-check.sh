# Sourced at sandbox start: warn if no JDK feature is enabled.
if ! command -v java >/dev/null 2>&1; then
  echo "maven-dev: no java found - enable a JDK, e.g. 'enclave --features +jdk-temurin-25,+maven-dev'" >&2
fi
