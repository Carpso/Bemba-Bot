param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectRef,
  
  [Parameter(Mandatory = $true)]
  [string]$AnonKey,
  
  [Parameter(Mandatory = $true)]
  [string]$ServiceRoleKey,
  
  [Parameter(Mandatory = $true)]
  [string]$GoogleTranslateApiKey
)

$ErrorActionPreference = "Stop"

Write-Host "=======================================" -ForegroundColor Cyan
Write-Host "  BembaBot - Full Deployment" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host ""

# 1. Link Supabase project
Write-Host "[1/5] Linking Supabase project..." -ForegroundColor Yellow
supabase link --project-ref $ProjectRef
if ($LASTEXITCODE -ne 0) { throw "Failed to link project" }
Write-Host "  Done!" -ForegroundColor Green
Write-Host ""

# 2. Push database migrations
Write-Host "[2/5] Pushing database migrations..." -ForegroundColor Yellow
supabase db push
if ($LASTEXITCODE -ne 0) { throw "Failed to push migrations" }
Write-Host "  Done!" -ForegroundColor Green
Write-Host ""

# 3. Deploy Edge Function
Write-Host "[3/5] Deploying chatbot Edge Function..." -ForegroundColor Yellow
supabase functions deploy chatbot --no-verify-jwt
if ($LASTEXITCODE -ne 0) { throw "Failed to deploy function" }
Write-Host "  Done!" -ForegroundColor Green
Write-Host ""

# 4. Set secrets
Write-Host "[4/5] Setting secrets..." -ForegroundColor Yellow
supabase secrets set GOOGLE_TRANSLATE_API_KEY=$GoogleTranslateApiKey
Write-Host "  Done!" -ForegroundColor Green
Write-Host ""

# 5. Update .env
Write-Host "[5/5] Updating .env file..." -ForegroundColor Yellow
@"
# Supabase
SUPABASE_URL=https://$ProjectRef.supabase.co
SUPABASE_ANON_KEY=$AnonKey
SUPABASE_SERVICE_ROLE_KEY=$ServiceRoleKey

# Google Cloud Translation API
GOOGLE_TRANSLATE_API_KEY=$GoogleTranslateApiKey
"@ | Out-File -FilePath ".env" -Encoding utf8 -NoNewline
Write-Host "  Done!" -ForegroundColor Green
Write-Host ""

Write-Host "=======================================" -ForegroundColor Green
Write-Host "  DEPLOYMENT COMPLETE!" -ForegroundColor Green
Write-Host "=======================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Build release APK: .\build_release.ps1 -Type apk" -ForegroundColor White
Write-Host "  2. Build release AAB: .\build_release.ps1 -Type aab" -ForegroundColor White
Write-Host "  3. Upload to Play Store Console" -ForegroundColor White
Write-Host ""
Write-Host "NOTE: The .env file has been configured." -ForegroundColor Yellow
Write-Host "You still need to:" -ForegroundColor Yellow
Write-Host "  - Build a keystore (see android\key.properties.template)" -ForegroundColor Yellow
Write-Host "  - Upload the APK/AAB to Google Play Console" -ForegroundColor Yellow
Write-Host "  - Set up subscription products in Play Console" -ForegroundColor Yellow
Write-Host ""

# Now build the Flutter app with the anon key as env var
Write-Host "Want to build now? (y/n): " -ForegroundColor Cyan -NoNewline
$build = Read-Host
if ($build -eq "y") {
  & ".\build_release.ps1" -Type apk
}
