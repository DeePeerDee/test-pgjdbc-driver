#!/bin/bash

set -e
rm -rf target

if
.scripts/compile-source.sh
.scripts/copy-resources.sh
.scripts/run-class.sh
