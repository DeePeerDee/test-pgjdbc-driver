#!/bin/bash

OPTION="$1"

find target/classes -type f -name "*.class" -print0 | xargs -0 javap -c -l -private -cp target/classes