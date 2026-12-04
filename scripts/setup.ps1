#requires -Version 5
$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath (Join-Path $PWD "pyproject.toml"))) {
    throw "ComfyUI checkout is missing pyproject.toml"
}

