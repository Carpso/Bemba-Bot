param(
  [ValidateSet("apk", "aab")]
  [string]$Type = "aab"
)

$ErrorActionPreference = "Stop"

$yaml = "pubspec.yaml"
$content = Get-Content $yaml -Raw

if ($content -match 'version:\s*([\d.]+)\+(\d+)') {
  $version = $Matches[1]
  $build = [int]$Matches[2] + 1
  Write-Host "Bumping build number: $($Matches[2]) -> $build" -ForegroundColor Green
  $content = $content -replace 'version:\s*[\d.]+\+\d+', "version: $version+$build"
  Set-Content $yaml -Value $content -NoNewline
  Write-Host "Building $Type with version $version+$build ..." -ForegroundColor Cyan
}

# Check for key.properties
if (-not (Test-Path "android\key.properties")) {
  Write-Host "WARNING: android\key.properties not found!" -ForegroundColor Yellow
  Write-Host "Creating from template - you'll need to set up your keystore." -ForegroundColor Yellow
  Copy-Item "android\key.properties.template" "android\key.properties" -ErrorAction SilentlyContinue
}

if ($Type -eq "aab") {
  flutter build appbundle --release
  Write-Host "AAB: build\app\outputs\bundle\release\app-release.aab" -ForegroundColor Green
} else {
  flutter build apk --release --split-per-abi
  Write-Host "APKs: build\app\outputs\flutter-apk\" -ForegroundColor Green
}
