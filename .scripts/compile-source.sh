#!/bin/bash

set -e
mkdir -p target/classes
find src/main/java -type f -name "*.java" -print0 | xargs -0 javac -g -parameters -d target/classes -cp lib/*