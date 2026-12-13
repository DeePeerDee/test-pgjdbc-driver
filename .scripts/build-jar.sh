#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PROJECT_NAME="$(basename "$PROJECT_ROOT")"

cd "$PROJECT_ROOT"

OUTPUT_JAR="target/${PROJECT_NAME}.jar"
STAGING_DIR="target/jar-staging"
MANIFEST="src/main/resources/META-INF/MANIFEST.MF"

rm -rf "$STAGING_DIR"
mkdir -p "$STAGING_DIR"

cp -r target/classes/. "$STAGING_DIR/"

(
  cd "$STAGING_DIR"
  for jar in ../../lib/*.jar; do
    [ -f "$jar" ] && jar -xf "$jar"
  done
  rm -rf META-INF/*.SF META-INF/*.DSA META-INF/*.RSA
)

jar -cvfm "$OUTPUT_JAR" "$MANIFEST" -C "$STAGING_DIR" .