#!/usr/bin/env bash
set -e -o pipefail

ADDITIONAL_ARGUMENTS=(--output test-results/semgrep-results.txt)
if git rev-parse --is-inside-work-tree &> /dev/null; then
    exec semgrep ci "${ADDITIONAL_ARGUMENTS[@]}" "$@"
else
    exec semgrep scan --error "${ADDITIONAL_ARGUMENTS[@]}" "$@"
fi
