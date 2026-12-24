#!/usr/bin/env bash
set -u
echo "slugtool tests, bash $BASH_VERSION on $(uname -sr)"
got=$(bash scripts/slug.sh "Release Notes 2026")
[ "$got" = "release-notes-2026" ] || { echo "FAIL slug: got $got"; exit 1; }
got=$(bash scripts/title.sh "Hello, World")
[ "$got" = "Hello-World" ] || { echo "FAIL title: got $got"; exit 1; }
# echo's trailing newline must not become a trailing dash
got=$(bash scripts/title.sh "v1.2 Notes")
[ "$got" = "v1-2-Notes" ] || { echo "FAIL title newline: got $got"; exit 1; }
echo "all tests passed"
