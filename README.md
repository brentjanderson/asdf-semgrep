[![CI](https://github.com/brentjanderson/asdf-semgrep/actions/workflows/ci.yml/badge.svg)](https://github.com/brentjanderson/asdf-semgrep/actions/workflows/ci.yml)

# ASDF Semgrep

[ASDF](https://asdf-vm.com) plugin for Semgrep.

## Requirements

- `bash`, `curl`
- Python 3 with the `venv` module. Recent semgrep releases need Python 3.10 or newer.

Semgrep stopped attaching prebuilt binaries to its GitHub releases after v1.15.0, so this plugin installs semgrep from [PyPI](https://pypi.org/project/semgrep/) into a private virtualenv for each version. Only the `semgrep` command is exposed through asdf shims.

## Install

```shell
asdf plugin add semgrep https://github.com/brentjanderson/asdf-semgrep.git
asdf list all semgrep
asdf install semgrep latest
asdf set semgrep latest   # asdf >= 0.16; use `asdf global semgrep latest` on older versions
semgrep --version
```

### Choosing a Python interpreter

The plugin uses `python3` from your `PATH`. Set `ASDF_SEMGREP_PYTHON` to use a different interpreter, for example when an older semgrep release does not support your default Python:

```shell
ASDF_SEMGREP_PYTHON=python3.11 asdf install semgrep 1.100.0
```

## Contributors

Special thanks to [asdf-github-cli](https://github.com/bartlomiejdanek/asdf-github-cli) author [Bartłomiej Danek](https://github.com/bartlomiejdanek) and [asdf-golang](https://github.com/kennyp/asdf-golang/) author [Kenny Parnell](https://github.com/kennyp) for their plugins. I lifted the code from their work as the baseline for asdf-semgrep.