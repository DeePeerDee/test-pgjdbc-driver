#!/bin/bash

set -e
JAR_PATH="${1:-$(ls lib/*.jar | head -n 1)}"
jar -tf "$JAR_PATH" | grep "\.class$" | grep -v '^META-INF/' | grep -v '^module-info\.class$' | sed 's/\.class$//; s/\//./g' | xargs javap -c -l -private -cp "lib/*"