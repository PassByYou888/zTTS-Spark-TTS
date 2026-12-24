<#
.SYNOPSIS
  In-process self-test for one zTTS-Spark-TTS engine (spawns the worker, synthesizes a short sentence, prints JSON result).
.EXAMPLE
  powershell -File <repo>\scripts\run_selftest.ps1 -Engine spark-tts
  powershell -File <repo>\scripts\run_selftest.ps1 -Engine spark-tts -Text "Hello, world."
#>
param(
    [string]$Python = $(if ($env:TTS_LF_PYTHON) { $env:TTS_LF_PYTHON } else { 'python' }),
    [Parameter(Mandatory = $true)][string]$Engine,
    [string]$Text = 'Hello, this is a zTTS-Spark-TTS selftest synthesis.'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$script = Join-Path $root 'tts_lf_service.py'
& $Python -X utf8 $script --selftest --engine $Engine --text $Text
exit $LASTEXITCODE