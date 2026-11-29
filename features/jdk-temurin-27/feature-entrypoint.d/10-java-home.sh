# Sourced at sandbox start. Points JAVA_HOME at the active `java`
# (update-alternatives default) unless the user already set it.
if [ -z "${JAVA_HOME:-}" ] && command -v java >/dev/null 2>&1; then
  JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
  export JAVA_HOME
fi
