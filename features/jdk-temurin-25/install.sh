#!/usr/bin/env bash
# Copyright (C) 2026 EclipseSource GmbH and others.
#
# This program and the accompanying materials are made available under the
# terms of the MIT License, which is available in the project root.
#
# SPDX-License-Identifier: MIT

# Install the Go linters Enclave's CI runs, in the user tool prefix. The
# pinned versions below must match scripts/install-go-linters.sh in
# eclipse-enclave/enclave: bump both together.

# Installs Eclipse Temurin JDK 25 at image build time (runs as root).
set -euo pipefail

JDK_VERSION=25
KEYRING=/etc/apt/keyrings/adoptium.gpg
LIST=/etc/apt/sources.list.d/adoptium.list

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends wget gpg ca-certificates

# Adoptium repo is shared by all temurin-* features; add it only once.
if [ ! -f "$LIST" ]; then
  install -d -m 0755 /etc/apt/keyrings
  wget -qO- https://packages.adoptium.net/artifactory/api/gpg/key/public \
    | gpg --dearmor -o "$KEYRING"
  . /etc/os-release
  echo "deb [signed-by=$KEYRING] https://packages.adoptium.net/artifactory/deb ${VERSION_CODENAME} main" > "$LIST"
  apt-get update
fi

apt-get install -y --no-install-recommends "temurin-${JDK_VERSION}-jdk"

# Arch-independent path, e.g. /usr/lib/jvm/temurin-21
real="$(ls -d /usr/lib/jvm/temurin-${JDK_VERSION}-jdk-* | head -n1)"
ln -sfn "$real" "/usr/lib/jvm/temurin-${JDK_VERSION}"

rm -rf /var/lib/apt/lists/*
