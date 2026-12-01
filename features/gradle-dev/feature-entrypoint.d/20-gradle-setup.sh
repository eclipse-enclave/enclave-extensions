# Copyright (C) 2026 EclipseSource GmbH and others.
#
# This program and the accompanying materials are made available under the
# terms of the MIT License, which is available in the project root.
#
# SPDX-License-Identifier: MIT

# Sourced at sandbox start (after the cache is mounted).
# No toolchain downloads at runtime: Gradle should use the JDKs from the
# jdk-temurin-* features (auto-detected under /usr/lib/jvm).
_gh="${GRADLE_USER_HOME:-$HOME/.gradle}"
if [ -d "$_gh" ] && [ ! -f "$_gh/gradle.properties" ]; then
  printf '%s\n' \
    '# written by enclave feature gradle-dev' \
    'org.gradle.java.installations.auto-download=false' \
    > "$_gh/gradle.properties" 2>/dev/null || true
fi
unset _gh
if ! command -v java >/dev/null 2>&1; then
  echo "gradle-dev: no java found - enable a JDK, e.g. 'enclave --features +jdk-temurin-25,+gradle-dev'" >&2
fi
