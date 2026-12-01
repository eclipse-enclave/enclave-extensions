#!/usr/bin/env bash
# Installs Apache Maven at image build time (runs as root).
set -euo pipefail

MAVEN_VERSION=3.9.16
BASE="https://archive.apache.org/dist/maven/maven-3/${MAVEN_VERSION}/binaries"
TGZ="apache-maven-${MAVEN_VERSION}-bin.tar.gz"


tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
wget -q -O "$tmp/$TGZ" "$BASE/$TGZ"
wget -q -O "$tmp/$TGZ.sha512" "$BASE/$TGZ.sha512"
echo "$(cut -d' ' -f1 "$tmp/$TGZ.sha512")  $tmp/$TGZ" | sha512sum -c -

mkdir -p /opt
tar -xzf "$tmp/$TGZ" -C /opt
ln -sfn "/opt/apache-maven-${MAVEN_VERSION}" /opt/maven
ln -sfn /opt/maven/bin/mvn /usr/local/bin/mvn

# The m2 cache is mounted at ~/.m2/repository. A missing parent would be
# created as root, leaving ~/.m2/settings.xml unwritable for the agent.
agent_home="$(getent passwd agent | cut -d: -f6)"
install -d -o agent -g "$(id -gn agent)" "$agent_home/.m2"

rm -rf /var/lib/apt/lists/*
