#!/bin/bash

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PROJECT_NAME="$(basename "$PROJECT_ROOT")"

cd "$PROJECT_ROOT"

JAR_PATH="target/${PROJECT_NAME}.jar"
JVM_ARGS=()
APP_ARGS=()

while [[ $# -gt 0 ]] do
  case "$1" in
    -m|--main-class)
      JAR_PATH="$2"
      shift 2
      ;;
    -D*|-X*|-ea|-da)
      JVM_ARGS+=("$1")
      shift
      ;;
    --)
      shift
      APP_ARGS+=("$@")
      break
      ;;
    -*)
      APP_ARGS+=("$1")
      shift
      ;;
    *)
      APP_ARGS+=("$1")
      shift
      ;;
  esac
done

java "${JVM_ARGS[@]}" -jar "$JAR_PATH" "${APP_ARGS[@]}"