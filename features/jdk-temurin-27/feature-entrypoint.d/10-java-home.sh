# Copyright (C) 2026 EclipseSource GmbH and others.
#
# This program and the accompanying materials are made available under the
# terms of the MIT License, which is available in the project root.
#
# SPDX-License-Identifier: MIT

# Install the Go linters Enclave's CI runs, in the user tool prefix. The
# pinned versions below must match scripts/install-go-linters.sh in
# eclipse-enclave/enclave: bump both together.

# Sourced at sandbox start. Points JAVA_HOME at the active `java`
# (update-alternatives default) unless the user already set it.
if [ -z "${JAVA_HOME:-}" ] && command -v java >/dev/null 2>&1; then
  JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
  export JAVA_HOME
fi
