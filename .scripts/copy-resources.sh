#!/bin/bash

set -e
mkdir -p target/classes
cp -r src/main/resources/* target/classes/ 2>dev/null || true
rm -rf target/classes/META-INF