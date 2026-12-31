[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$ApkPath,
    [Parameter(Mandatory = $true)][string]$ApktoolJar,
    [Parameter(Mandatory = $true)][string]$BuildTools,
    [Parameter(Mandatory = $true)][string]$Keystore,
    [Parameter(Mandatory = $true)][string]$KeyAlias,
    [string]$StorePasswordEnv = "MODERN_SETTINGS_KS_PASS",
    [string]$KeyPasswordEnv = "MODERN_SETTINGS_KEY_PASS",
    [string]$ApplicationId = "com.google.android.inputmethod.pinyin.compat",
    [switch]$Debuggable,
    [bool]$OverrideEmoji = $false
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$WorkDir = Join-Path $RepoRoot "work/decoded"
$BuildDir = Join-Path $RepoRoot "build"
$DistDir = Join-Path $RepoRoot "dist"
$FrameworkDir = Join-Path $RepoRoot "work/apktool-framework"
$TempDir = Join-Path $RepoRoot "work/tmp"

$ApkPath = (Resolve-Path $ApkPath).Path
$ApktoolJar = (Resolve-Path $ApktoolJar).Path
$Zipalign = (Resolve-Path (Join-Path $BuildTools "zipalign.exe")).Path
$SignerJar = (Resolve-Path (Join-Path $BuildTools "lib/apksigner.jar")).Path
foreach ($name in @($StorePasswordEnv, $KeyPasswordEnv)) {
    if ($name -notmatch '^[A-Za-z_][A-Za-z0-9_]*$' -or ![Environment]::GetEnvironmentVariable($name)) {
        throw "Missing signing password environment variable"
    }
}
$Keystore = (Resolve-Path $Keystore).Path

New-Item -ItemType Directory -Force $BuildDir, $DistDir, $FrameworkDir, $TempDir | Out-Null
if (Test-Path $WorkDir) {
    Remove-Item -Recurse -Force $WorkDir
}

# Keep Java/apktool/signer temporary files inside the repository workspace.
$env:TEMP = $TempDir
$env:TMP = $TempDir
$env:JAVA_TOOL_OPTIONS = "-Djava.io.tmpdir=$TempDir"

Write-Host "[1/4] Decoding original APK..."
& java -jar $ApktoolJar d -f -p $FrameworkDir -o $WorkDir $ApkPath
if ($LASTEXITCODE -ne 0) { throw "apktool decode failed" }

Write-Host "[2/4] Applying compatibility patches..."
$Version = ConvertFrom-StringData (Get-Content -Raw (Join-Path $RepoRoot "version.properties"))
$PatchArguments = @($WorkDir, "--application-id", $ApplicationId,
    "--version-name", $Version.VERSION_NAME, "--version-code", $Version.VERSION_CODE)
if ($Debuggable) {
    $PatchArguments += "--debuggable"
}
if ($OverrideEmoji) {
    $PatchArguments += "--override-emoji"
} else {
    $PatchArguments += "--no-override-emoji"
}
& python (Join-Path $PSScriptRoot "apply_patches.py") @PatchArguments
if ($LASTEXITCODE -ne 0) { throw "patching failed" }

$UnsignedApk = Join-Path $BuildDir "google-pinyin-4.5.2-compat-unsigned.apk"
Write-Host "[3/4] Rebuilding APK..."
& java -jar $ApktoolJar b -p $FrameworkDir -o $UnsignedApk $WorkDir
if ($LASTEXITCODE -ne 0) { throw "apktool build failed" }

Write-Host "[4/4] Aligning, signing and verifying APK..."
$Aligned = Join-Path $BuildDir "google-pinyin-4.5.2-compat-aligned.apk"
$Signed = Join-Path $DistDir "google-pinyin-4.5.2-compat-aligned-signed.apk"
& $Zipalign -f -P 16 4 $UnsignedApk $Aligned
if ($LASTEXITCODE -ne 0) { throw "APK alignment failed" }
& java -jar $SignerJar sign --ks $Keystore --ks-key-alias $KeyAlias `
    --ks-pass "env:$StorePasswordEnv" --key-pass "env:$KeyPasswordEnv" --out $Signed $Aligned
if ($LASTEXITCODE -ne 0) { throw "APK signing failed" }
& java -jar $SignerJar verify --verbose $Signed
if ($LASTEXITCODE -ne 0) { throw "APK verification failed" }

Write-Host "Done. Signed APK is in: $DistDir"
