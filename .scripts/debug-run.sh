#!/bin/bash

set -e
MAIN_CLASS="com.example.Main"
JVM_ARGS=()
APP_ARGS=()

while [[ $# -gt 0 ]] do
  case "$1" in
    -m|--main-class)
      MAIN_CLASS="$2"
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

java -agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=5005 "${JVM_ARGS[@]}" -cp "target/classes;lib/*" "$MAIN_CLASS" "${APP_ARGS[@]}"
