[CmdletBinding()]
param(
    [switch]$Apply,
    [string]$SourceRoot = "C:\Users\fuad1\Desktop\Workspace_agentsystem&Vault\Agent_system_project"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$sourceRootFull = [System.IO.Path]::GetFullPath($SourceRoot)
$repositoryRoot = [System.IO.Path]::GetFullPath((Split-Path -Parent $PSScriptRoot))
$sourcePrefix = $sourceRootFull.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
$repositoryPrefix = $repositoryRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar

if (-not (Test-Path -LiteralPath $sourceRootFull -PathType Container)) {
    throw "Working source does not exist: $sourceRootFull"
}

if (-not (Test-Path -LiteralPath (Join-Path $repositoryRoot ".git") -PathType Container)) {
    throw "The destination is not the expected Git repository: $repositoryRoot"
}

$mappings = @(
    @{ Source = "Agent_System"; Destination = "Agent_System" },
    @{ Source = "Project_Template"; Destination = "Project_Template" },
    @{ Source = "Archive"; Destination = "Archive" },
    @{ Source = "Projects\Thesis_Project"; Destination = "Projects\Thesis_Project" }
)

$commonArguments = @(
    "/MIR",
    "/R:2",
    "/W:1",
    "/COPY:DAT",
    "/DCOPY:DAT",
    "/XJ",
    "/XD", ".git", ".ssh", "secrets", "credentials", "__pycache__", ".venv", "cache", "tmp",
    "/XF", ".env", ".env.*", "id_ed25519", "id_rsa", "*.pem", "*.key"
)

if (-not $Apply) {
    Write-Host "PREVIEW ONLY: no repository files will be changed." -ForegroundColor Yellow
}

foreach ($mapping in $mappings) {
    $sourcePath = [System.IO.Path]::GetFullPath((Join-Path $sourceRootFull $mapping.Source))
    $destinationPath = [System.IO.Path]::GetFullPath((Join-Path $repositoryRoot $mapping.Destination))

    if (-not $sourcePath.StartsWith($sourcePrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Source path escaped the approved working root: $sourcePath"
    }

    if (-not $destinationPath.StartsWith($repositoryPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Destination path escaped the repository root: $destinationPath"
    }

    if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
        throw "Approved source path is missing: $sourcePath"
    }

    $arguments = @($sourcePath, $destinationPath) + $commonArguments
    if (-not $Apply) {
        $arguments += "/L"
    }

    Write-Host ""
    Write-Host "$($mapping.Source) -> $($mapping.Destination)" -ForegroundColor Cyan
    & robocopy @arguments
    $robocopyExitCode = $LASTEXITCODE

    if ($robocopyExitCode -ge 8) {
        throw "Robocopy failed for $($mapping.Source) with exit code $robocopyExitCode."
    }
}

Write-Host ""
if ($Apply) {
    Write-Host "Synchronization complete. Review with git status and git diff before committing." -ForegroundColor Green
}
else {
    Write-Host "Preview complete. Re-run with -Apply only after reviewing the proposed changes." -ForegroundColor Yellow
}

exit 0
