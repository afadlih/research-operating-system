# Install ROS Skills (privat) ke semua AI di Windows.
# Cara pakai:  .\install.ps1
# Update:      .\install.ps1 -Force
# Hanya ke satu AI: .\install.ps1 -Only claude
# Copy, bukan symlink (symlink di Windows butuh admin).
param(
  [switch]$Force,
  [string]$Only = "",
  [switch]$Project
)
$ErrorActionPreference = "Stop"
$Src = Join-Path $PSScriptRoot "skills"
Write-Host "Sumber skills: $Src"

function Install-One($Dest, $Label) {
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  Get-ChildItem -Directory $Src | ForEach-Object {
    $Name = $_.Name
    $Target = Join-Path $Dest $Name
    if (Test-Path $Target) {
      if ($Force) { Remove-Item -Recurse -Force $Target }
      else { Write-Host "  skip $Label/$Name (sudah ada, pakai -Force untuk menimpa)"; return }
    }
    Copy-Item -Recurse -Force $_.FullName $Target
    Write-Host "  ok $Label/$Name"
  }
  $Old = Join-Path $Dest "research-writing-naturalization"
  if (Test-Path $Old) {
    Remove-Item -Recurse -Force $Old
    Write-Host "  hapus $Label/research-writing-naturalization (sudah gabung ke research-writing)"
  }
}

function Want($Key) {
  if ([string]::IsNullOrEmpty($Only)) { return $true }
  $List = ",$Only,".ToLower()
  return $List.Contains(",$($Key.ToLower()),")
}

if ($Project) {
  Install-One ".\.agents\skills" "Project .agents"
  Install-One ".\.claude\skills" "Project .claude"
} else {
  # .agents/skills adalah folder bersama yang dibaca Codex, Gemini CLI,
  # Cursor, dan Copilot — jadi tiap AI itu ikut memasang ke sana.
  if (Want "claude")  { Install-One "$env:USERPROFILE\.claude\skills" "Claude Code" }
  if ((Want "codex") -or (Want "gemini") -or (Want "cursor") -or (Want "copilot")) {
    Install-One "$env:USERPROFILE\.agents\skills" "Agents (Codex/Gemini/Cursor/Copilot)"
  }
  if (Want "codex")   { Install-One "$env:USERPROFILE\.codex\skills" "Codex (legacy)" }
  if (Want "gemini")  { Install-One "$env:USERPROFILE\.gemini\skills" "Gemini CLI" }
  if (Want "cursor")  { Install-One "$env:USERPROFILE\.cursor\skills" "Cursor" }
  if (Want "copilot") { Install-One "$env:USERPROFILE\.copilot\skills" "Copilot" }
}

Write-Host ""
Write-Host "Selesai. Restart AI kamu, lalu cek:"
Write-Host "  Claude Code: ketik / lalu lihat daftar skill"
Write-Host "  Codex: ketik `$ lalu lihat daftar skill"
Write-Host "  Gemini CLI: jalankan /skills list"
