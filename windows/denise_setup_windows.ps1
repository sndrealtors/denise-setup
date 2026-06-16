$ErrorActionPreference = "Stop"

Write-Host "Denise setup helper for Windows"
Write-Host "This only prepares GitHub CLI, Node/npm, and Higgsfield CLI. It will not process photos or use credits."
Write-Host ""

function Test-Command($name) {
  return [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

if (-not (Test-Command "gh")) {
  Write-Host "GitHub CLI not found."
  if (Test-Command "winget") {
    Write-Host "Installing GitHub CLI with winget..."
    winget install --id GitHub.cli -e --source winget
  } else {
    Write-Host "Please install GitHub CLI from: https://cli.github.com/"
  }
} else {
  Write-Host "GitHub CLI found."
}

if (-not (Test-Command "node") -or -not (Test-Command "npm")) {
  Write-Host "Node.js/npm not found."
  if (Test-Command "winget") {
    Write-Host "Installing Node.js LTS with winget..."
    winget install --id OpenJS.NodeJS.LTS -e --source winget
  } else {
    Write-Host "Please install Node.js LTS from: https://nodejs.org/"
  }
} else {
  Write-Host "Node.js/npm found."
}

$installDir = Join-Path $env:USERPROFILE ".snd_robot\higgsfield-cli"
$higgsfieldCmd = Join-Path $installDir "node_modules\.bin\higgsfield.cmd"

if (-not (Test-Path $higgsfieldCmd)) {
  Write-Host "Installing Higgsfield CLI into $installDir ..."
  New-Item -ItemType Directory -Force $installDir | Out-Null
  Push-Location $installDir
  npm install @higgsfield/cli
  Pop-Location
} else {
  Write-Host "Higgsfield CLI found at $higgsfieldCmd"
}

$pathFile = Join-Path $env:USERPROFILE ".snd_robot\higgsfield_cli_path"
New-Item -ItemType Directory -Force (Split-Path $pathFile) | Out-Null
Set-Content -Path $pathFile -Value $higgsfieldCmd -Encoding UTF8

Write-Host ""
Write-Host "Next login steps:"
Write-Host "1. GitHub login:"
Write-Host "   gh auth login --hostname github.com --git-protocol https --web"
Write-Host "   If browser does not open, manually open https://github.com/login/device"
Write-Host ""
Write-Host "2. Higgsfield login:"
Write-Host "   $higgsfieldCmd auth login"
Write-Host ""
Write-Host "After both logins pass, ask Codex to install Denise from Sophia's private repo."
