param(
    [ValidateSet("antigravity", "codex", "claude", "cursor", "project", "all")]
    [string]$Target = $(if ($env:POTETO_TARGET) { $env:POTETO_TARGET } else { "antigravity" }),

    [string]$ProjectDir = $(if ($env:POTETO_PROJECT_DIR) { $env:POTETO_PROJECT_DIR } else { (Get-Location).Path })
)

& {
    param($Target, $ProjectDir, $ScriptDir)

    $ErrorActionPreference = "Stop"
    $ProgressPreference = "SilentlyContinue"

    $RepoZipUrl = "https://github.com/unfinished11/poteto-prompt/archive/refs/heads/main.zip"
    $TempDir = $null

    try {
        if ($ScriptDir -and (Test-Path (Join-Path $ScriptDir "SKILL.md"))) {
            $SourceRoot = $ScriptDir
        } else {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
            $TempDir = Join-Path $env:TEMP ("poteto-prompt-" + [guid]::NewGuid().ToString("N"))
            New-Item -ItemType Directory -Force -Path $TempDir | Out-Null
            $ZipPath = Join-Path $TempDir "poteto-prompt.zip"
            $ExtractDir = Join-Path $TempDir "extracted"

            Write-Host "Downloading poteto-prompt from GitHub..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri $RepoZipUrl -OutFile $ZipPath -UseBasicParsing
            Expand-Archive -Path $ZipPath -DestinationPath $ExtractDir -Force

            $SourceRoot = Join-Path $ExtractDir "poteto-prompt-main"
            if (-not (Test-Path (Join-Path $SourceRoot "SKILL.md"))) {
                $Found = Get-ChildItem -Path $ExtractDir -Filter "SKILL.md" -Recurse | Select-Object -First 1
                if (-not $Found) {
                    throw "Downloaded archive does not contain SKILL.md."
                }
                $SourceRoot = $Found.DirectoryName
            }
        }

        $Targets = @()
        switch ($Target) {
            "antigravity" { $Targets += (Join-Path $HOME ".gemini\config\skills\poteto-prompt") }
            "codex"       { $Targets += (Join-Path $HOME ".agents\skills\poteto-prompt") }
            "claude"      { $Targets += (Join-Path $HOME ".claude\skills\poteto-prompt") }
            "cursor"      { $Targets += (Join-Path $HOME ".cursor\skills\poteto-prompt") }
            "project"     { $Targets += (Join-Path $ProjectDir ".agents\skills\poteto-prompt") }
            "all"         {
                $Targets += (Join-Path $HOME ".gemini\config\skills\poteto-prompt")
                $Targets += (Join-Path $HOME ".agents\skills\poteto-prompt")
                $Targets += (Join-Path $HOME ".claude\skills\poteto-prompt")
                $Targets += (Join-Path $HOME ".cursor\skills\poteto-prompt")
            }
        }

        foreach ($Dest in $Targets) {
            $RefDest = Join-Path $Dest "references"
            New-Item -ItemType Directory -Force -Path $RefDest | Out-Null
            Copy-Item -Force -Path (Join-Path $SourceRoot "SKILL.md") -Destination (Join-Path $Dest "SKILL.md")
            Copy-Item -Force -Path (Join-Path $SourceRoot "references\*.md") -Destination $RefDest
            Write-Host "Installed poteto-prompt -> $Dest" -ForegroundColor Green
        }
    } finally {
        if ($TempDir -and (Test-Path $TempDir)) {
            Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
        }
    }
} $Target $ProjectDir $PSScriptRoot
