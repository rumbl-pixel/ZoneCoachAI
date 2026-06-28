$ErrorActionPreference = "Stop"

$swiftRoot = Join-Path $env:LOCALAPPDATA "Programs\Swift"
$swift = Join-Path $swiftRoot "Toolchains\6.3.2+Asserts\usr\bin\swift.exe"
$runtimeBin = Join-Path $swiftRoot "Runtimes\6.3.2\usr\bin"
$sdkRoot = Join-Path $swiftRoot "Platforms\6.3.2\Windows.platform\Developer\SDKs\Windows.sdk"
$sdkBin = Join-Path $sdkRoot "usr\bin"
$vcVars = "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"

if (!(Test-Path $swift)) {
    throw "Swift was not found at $swift. Install it with: winget install --id Swift.Toolchain"
}

if (!(Test-Path $vcVars)) {
    throw "Visual Studio C++ Build Tools were not found. Install them with the command in README.md."
}

$env:SDKROOT = $sdkRoot
$env:Path = "$($swift | Split-Path);$runtimeBin;$sdkBin;$env:Path"

cmd /s /c "`"$vcVars`" >nul && `"$swift`" test"
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
