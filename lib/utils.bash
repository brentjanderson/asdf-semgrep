#!/usr/bin/env bash

# Shared helpers for the asdf-semgrep plugin.

fail() {
  echo >&2 "asdf-semgrep: $*"
  exit 1
}

# Semgrep is published to PyPI with prebuilt wheels (CLI + semgrep-core) for
# every release. GitHub releases stopped carrying binaries after v1.15.0.
# shellcheck disable=SC2034 # used by the scripts that source this file
readonly PYPI_JSON_URL="https://pypi.org/pypi/semgrep/json"

# Pick a Python interpreter. ASDF_SEMGREP_PYTHON overrides the search,
# e.g. ASDF_SEMGREP_PYTHON=python3.12 asdf install semgrep latest
find_python() {
  local candidate
  for candidate in "${ASDF_SEMGREP_PYTHON:-}" python3 python; do
    [ -n "$candidate" ] || continue
    if command -v "$candidate" >/dev/null 2>&1 &&
      "$candidate" -c 'import sys, venv; sys.exit(0 if sys.version_info[0] == 3 else 1)' >/dev/null 2>&1; then
      command -v "$candidate"
      return 0
    fi
  done
  fail "a Python 3 interpreter with the venv module is required (set ASDF_SEMGREP_PYTHON to choose one)"
}
