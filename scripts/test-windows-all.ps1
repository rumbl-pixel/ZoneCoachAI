$ErrorActionPreference = "Stop"

Push-Location (Resolve-Path (Join-Path $PSScriptRoot ".."))
try {
    .\scripts\test-windows-shared.ps1

    Push-Location backend
    try {
        npm test
        npm run build
    } finally {
        Pop-Location
    }
} finally {
    Pop-Location
}
