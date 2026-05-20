try {
    $moduleRoot = Split-Path -Parent $PSCommandPath
} catch {
    $moduleRoot = $PSScriptRoot
}

$loggingModulePath = Join-Path $moduleRoot '..\NTK.Logging\NTK.Logging.psd1'
if (Test-Path $loggingModulePath) {
    Import-Module $loggingModulePath -Force -ErrorAction SilentlyContinue
}

Get-ChildItem -Path $PSScriptRoot\Functions\*.ps1 | ForEach-Object {
    . $_.FullName
}
