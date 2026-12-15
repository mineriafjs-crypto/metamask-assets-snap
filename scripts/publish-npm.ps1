#Requires -Version 5.1
<#
.SYNOPSIS
  Preflight + publish + verify for @oman2026/metamask-assets-snap (scoped public).

.DESCRIPTION
  Aligns with npm docs:
  - https://docs.npmjs.com/about-npm
  - https://docs.npmjs.com/creating-and-publishing-scoped-public-packages/
  - https://docs.npmjs.com/updating-your-published-package-version-number
  - https://docs.npmjs.com/creating-and-viewing-access-tokens/

  Auth (one of):
  A) Interactive:  npm login --auth-type=web
  B) Token env:    $env:NPM_TOKEN = "<granular token Read and write publish>"
                   then this script writes a temporary .npmrc (never committed)

  Direct publish requires 2FA on the account OR a granular token with Bypass 2FA.
  Alternative: npm stage publish  (then approve with 2FA on npmjs.com).

.PARAMETER StageOnly
  Use staged publishing (CI-safe); maintainer must Approve with 2FA on npmjs.

.PARAMETER SkipBuild
  Skip mm-snap build (use existing dist/).

.PARAMETER DryRun
  Run pack + checks only; do not publish.
#>
[CmdletBinding()]
param(
  [switch]$StageOnly,
  [switch]$SkipBuild,
  [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
# PSScriptRoot = .../scripts → package root is parent
$Pkg = Split-Path $PSScriptRoot -Parent
Set-Location $Pkg

function Write-Step([string]$msg) { Write-Host "`n=== $msg ===" -ForegroundColor Cyan }

Write-Step "0) Entorno"
Write-Host "node $(node -v) | npm $(npm -v)"
Write-Host "cwd: $Pkg"

$pkgJson = Get-Content "$Pkg\package.json" -Raw | ConvertFrom-Json
$name = $pkgJson.name
$ver = $pkgJson.version
Write-Host "package: $name@$ver"

Write-Step "1) Auth"
$npmrcTemp = $null
$who = $null
try {
  $who = (npm whoami 2>$null)
} catch { $who = $null }

if (-not $who) {
  if ($env:NPM_TOKEN -and $env:NPM_TOKEN.Trim().Length -gt 8) {
    $npmrcTemp = Join-Path $Pkg '.npmrc.publish.tmp'
    @(
      'registry=https://registry.npmjs.org/'
      "//registry.npmjs.org/:_authToken=$($env:NPM_TOKEN.Trim())"
      'always-auth=true'
    ) | Set-Content -Path $npmrcTemp -Encoding ascii
    Copy-Item $npmrcTemp (Join-Path $Pkg '.npmrc') -Force
    Write-Host "Auth: NPM_TOKEN → .npmrc temporal (gitignored)"
    $who = (npm whoami 2>$null)
  }
}

if (-not $who) {
  Write-Host @"

BLOQUEO: no hay sesión npm.
Según docs npm:
  1) npm login --auth-type=web
     (cuenta maintainer: oman2026)
  2) O crear Granular Access Token en
     https://www.npmjs.com/settings/~/tokens
     - Permissions: Read and write (publish and stage)
     - Packages: @oman2026/metamask-assets-snap (o scope @oman2026)
     - Opcional CI: Bypass two-factor authentication
     Luego: `$env:NPM_TOKEN = '<token>'; .\scripts\publish-npm.ps1

"@ -ForegroundColor Yellow
  exit 2
}
Write-Host "whoami: $who"

Write-Step "2) Seguridad tarball (.npmignore)"
$forbidden = @('.env', '.npmrc', 'node_modules', 'ALLOWLIST_SUBMISSION.local.md', '.secrets')
foreach ($f in $forbidden) {
  if (Test-Path (Join-Path $Pkg $f)) {
    Write-Host "local exists (must NOT be packed): $f"
  }
}

if (-not $SkipBuild) {
  Write-Step "3) Build"
  npm run build
} else {
  Write-Step "3) Build (omitido)"
}

$manifest = Get-Content "$Pkg\snap.manifest.json" -Raw | ConvertFrom-Json
if ($manifest.version -ne $ver) {
  throw "snap.manifest.json version $($manifest.version) != package.json $ver"
}
Write-Host "manifest shasum: $($manifest.source.shasum)"
Write-Host "scopes: $($manifest.initialPermissions.'endowment:assets'.scopes -join ', ')"

Write-Step "4) npm pack --dry-run"
npm pack --dry-run
Get-ChildItem $Pkg -Filter '*.tgz' | Remove-Item -Force -ErrorAction SilentlyContinue

$remote = $null
try {
  $remote = npm view $name version 2>$null
} catch { $remote = $null }
Write-Host "registry latest: $remote | local: $ver"
if ($remote -eq $ver) {
  Write-Host "WARN: $ver ya existe en registry — publish fallará (usa bump o unpublish no recomendado)." -ForegroundColor Yellow
}

if ($DryRun) {
  Write-Step "DryRun OK — sin publish"
  exit 0
}

Write-Step "5) Publish"
if ($StageOnly) {
  Write-Host "Modo staged (docs: npm stage publish) — luego Approve con 2FA en npmjs.com"
  npm stage publish
  npm stage list $name
} else {
  # scoped public requires --access public (docs npm)
  npm publish --access public
}

Write-Step "6) Verificar registry"
Start-Sleep -Seconds 3
$after = npm view $name version description homepage --json | ConvertFrom-Json
Write-Host ($after | ConvertTo-Json -Compress)
if ($after.version -ne $ver -and -not $StageOnly) {
  throw "Post-publish version mismatch: registry=$($after.version) local=$ver"
}

$readmeProbe = npm view $name readme 2>$null
if ($readmeProbe -match 'monarcaproject') {
  throw "README en registry aún contiene monarcaproject (desactualizado)"
}
if ($readmeProbe -notmatch 'primevertexlabs' -and -not $StageOnly) {
  Write-Host "WARN: README registry no menciona primevertexlabs aún (CDN cache?)" -ForegroundColor Yellow
} else {
  Write-Host "README OK (PVL / sin monarca legacy)" -ForegroundColor Green
}

Write-Step "7) Limpieza auth temporal"
if ($npmrcTemp -and (Test-Path (Join-Path $Pkg '.npmrc'))) {
  Remove-Item (Join-Path $Pkg '.npmrc') -Force -ErrorAction SilentlyContinue
  Remove-Item $npmrcTemp -Force -ErrorAction SilentlyContinue
  Write-Host "Removed temporary .npmrc"
}

Write-Host "`nCOMPLETO: https://www.npmjs.com/package/$name" -ForegroundColor Green
exit 0
