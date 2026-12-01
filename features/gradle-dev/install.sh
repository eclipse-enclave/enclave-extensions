#!/usr/bin/env bash
# Copyright (C) 2026 EclipseSource GmbH and others.
#
# This program and the accompanying materials are made available under the
# terms of the MIT License, which is available in the project root.
#
# SPDX-License-Identifier: MIT

# Installs Gradle at image build time (runs as root).
set -euo pipefail

GRADLE_VERSION=9.9.0
BASE="https://services.gradle.org/distributions"
ZIP="gradle-${GRADLE_VERSION}-bin.zip"


tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
wget -q -O "$tmp/$ZIP" "$BASE/$ZIP"
wget -q -O "$tmp/$ZIP.sha256" "$BASE/$ZIP.sha256"
echo "$(cat "$tmp/$ZIP.sha256")  $tmp/$ZIP" | sha256sum -c -

mkdir -p /opt
unzip -q "$tmp/$ZIP" -d /opt
ln -sfn "/opt/gradle-${GRADLE_VERSION}" /opt/gradle
ln -sfn /opt/gradle/bin/gradle /usr/local/bin/gradle
