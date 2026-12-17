[CmdletBinding()]
param(
    [ValidateSet("all", "core", "web", "flutter", "go", "rust")]
    [string[]]$Groups = @("all"),

    [switch]$InstallGeminiMd,

    [switch]$Force
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceSkillsDir = Join-Path $RepoRoot "skills"
$SourceGeminiMd = Join-Path $RepoRoot "templates\GEMINI.md"

$TargetRoot = Join-Path $HOME ".gemini"
$TargetSkillsDir = Join-Path $TargetRoot "config\skills"
$TargetGeminiMd = Join-Path $TargetRoot "GEMINI.md"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BackupRoot = Join-Path $TargetRoot "backups\$Timestamp"

$GroupMap = @{
    core = @(
        "anti-overengineering",
        "anti-sycophancy",
        "context-mode",
        "task-planning",
        "spec-and-tdd",
        "systematic-debugging",
        "verification-and-testing",
        "api-and-security-check",
        "pre-commit-review"
    )
    web = @(
        "editorial-web-ui",
        "vercel-react",
        "cloudflare-workers",
        "seo-geo"
    )
    flutter = @(
        "flutter-clean-architecture",
        "flutter-android-ui-design"
    )
    go = @(
        "go-backend"
    )
    rust = @(
        "rust-systems"
    )
}

$SelectedSkills = [System.Collections.Generic.HashSet[string]]::new()
if ($Groups -contains "all") {
    Get-ChildItem -Path $SourceSkillsDir -Directory | ForEach-Object {
        [void]$SelectedSkills.Add($_.Name)
    }
} else {
    foreach ($g in $Groups) {
        foreach ($s in $GroupMap[$g]) {
            [void]$SelectedSkills.Add($s)
        }
    }
}

New-Item -ItemType Directory -Force -Path $TargetSkillsDir | Out-Null

$BackupCreated = $false
function Ensure-BackupDir {
    if (-not $script:BackupCreated) {
        New-Item -ItemType Directory -Force -Path $BackupRoot | Out-Null
        $script:BackupCreated = $true
    }
}

foreach ($skill in $SelectedSkills) {
    $src = Join-Path $SourceSkillsDir $skill
    $dst = Join-Path $TargetSkillsDir $skill
    if (-not (Test-Path $src)) {
        Write-Warning "Skill not found in source: $skill"
        continue
    }
    if (Test-Path $dst) {
        Ensure-BackupDir
        $skillBackup = Join-Path $BackupRoot "skills"
        New-Item -ItemType Directory -Force -Path $skillBackup | Out-Null
        Copy-Item -Path $dst -Destination (Join-Path $skillBackup $skill) -Recurse -Force
        Remove-Item -Path $dst -Recurse -Force
    }
    Copy-Item -Path $src -Destination $dst -Recurse -Force
    Write-Host "[OK] Installed skill: $skill"
}

$shouldInstallGemini = $InstallGeminiMd.IsPresent
if (-not $shouldInstallGemini) {
    $answer = Read-Host "Install templates/GEMINI.md to $TargetGeminiMd? (y/N)"
    if ($answer -match "^[Yy]$") {
        $shouldInstallGemini = $true
    }
}

if ($shouldInstallGemini) {
    $proceed = $true
    if ((Test-Path $TargetGeminiMd) -and (-not $Force)) {
        $overwrite = Read-Host "$TargetGeminiMd already exists. Back up and overwrite? (y/N)"
        if ($overwrite -notmatch "^[Yy]$") {
            $proceed = $false
            Write-Host "[SKIP] Kept existing $TargetGeminiMd"
        }
    }
    if ($proceed) {
        if (Test-Path $TargetGeminiMd) {
            Ensure-BackupDir
            Copy-Item -Path $TargetGeminiMd -Destination (Join-Path $BackupRoot "GEMINI.md") -Force
        }
        Copy-Item -Path $SourceGeminiMd -Destination $TargetGeminiMd -Force
        Write-Host "[OK] Installed GEMINI.md to $TargetGeminiMd"
    }
}

if ($BackupCreated) {
    Write-Host "[INFO] Backup saved to: $BackupRoot"
}
Write-Host "[DONE] Installed $($SelectedSkills.Count) skill(s) into $TargetSkillsDir"
