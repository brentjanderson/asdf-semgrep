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
is_usable_python() {
  command -v "$1" >/dev/null 2>&1 &&
    "$1" -c 'import sys, venv; sys.exit(0 if sys.version_info[0] == 3 else 1)' >/dev/null 2>&1
}

find_python() {
  local candidate

  # An explicit choice is used as-is, never silently replaced.
  if [ -n "${ASDF_SEMGREP_PYTHON:-}" ]; then
    is_usable_python "$ASDF_SEMGREP_PYTHON" ||
      fail "ASDF_SEMGREP_PYTHON=${ASDF_SEMGREP_PYTHON} is not a Python 3 interpreter with the venv module"
    command -v "$ASDF_SEMGREP_PYTHON"
    return 0
  fi

  for candidate in python3 python; do
    if is_usable_python "$candidate"; then
      command -v "$candidate"
      return 0
    fi
  done
  fail "a Python 3 interpreter with the venv module is required (set ASDF_SEMGREP_PYTHON to choose one)"
}
