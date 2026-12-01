# Copyright (C) 2026 EclipseSource GmbH and others.
#
# This program and the accompanying materials are made available under the
# terms of the MIT License, which is available in the project root.
#
# SPDX-License-Identifier: MIT

# Sourced at sandbox start: warn if no JDK feature is enabled.
if ! command -v java >/dev/null 2>&1; then
  echo "maven-dev: no java found - enable a JDK, e.g. 'enclave --features +jdk-temurin-25,+maven-dev'" >&2
fi
