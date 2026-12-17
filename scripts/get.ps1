# Get MUIOGO-AI on Windows with one line, in PowerShell:
#
#   irm https://raw.githubusercontent.com/EAPD-DRB/MUIOGO-AI/main/scripts/get.ps1 | iex
#
# It makes sure git is there (if not, it downloads Git for Windows' official portable edition,
# MinGit, into your own folder: no administrator rights, checksum-verified), puts MUIOGO-AI in
# your home folder (or updates it), and runs the installer. With no options it sets up the
# Philippines; to choose, run the installer itself afterwards (see --list).
#
# Everything is inside a function and ends with `return`, never `exit`: this text runs in your
# own PowerShell window, and `exit` would close it.

function Get-MuiogoAI {
    param([string[]]$InstallerArgs)

    $Repo   = if ($env:MUIOGO_AI_REPO)   { $env:MUIOGO_AI_REPO }   else { "https://github.com/EAPD-DRB/MUIOGO-AI.git" }
    $Branch = if ($env:MUIOGO_AI_BRANCH) { $env:MUIOGO_AI_BRANCH } else { "main" }
    $Target = Join-Path $HOME "MUIOGO-AI"
    $Shown  = "~\MUIOGO-AI"

    # Windows PowerShell 5.1 can default to old TLS; GitHub needs 1.2. Progress bars make
    # downloads in 5.1 many times slower.
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $ProgressPreference = "SilentlyContinue"

    Write-Host ""
    Write-Host "  Getting MUIOGO-AI"
    Write-Host ""

    # -- 1. git ----------------------------------------------------------------------------
    if (Get-Command git -ErrorAction SilentlyContinue) {
        Write-Host "  git .................................................. found"
    } else {
        Write-Host -NoNewline "  git .................................................. "
        try {
            $arch = if ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { "arm64" } else { "64-bit" }
            $release = Invoke-RestMethod "https://api.github.com/repos/git-for-windows/git/releases/latest" -Headers @{ "User-Agent" = "MUIOGO-AI-getter" }
            $asset = $release.assets | Where-Object { $_.name -match "^MinGit-[\d.]+-$arch\.zip$" } | Select-Object -First 1
            if (-not $asset) { throw "no MinGit download for $arch in Git for Windows' latest release" }
            $want = $null
            if ($asset.digest -and $asset.digest.StartsWith("sha256:")) { $want = $asset.digest.Substring(7) }
            if (-not $want) {
                $row = ($release.body -split "`n") | Where-Object { $_ -match [regex]::Escape($asset.name) + "\s*\|\s*([0-9a-fA-F]{64})" } | Select-Object -First 1
                if ($row -and ($row -match "([0-9a-fA-F]{64})")) { $want = $Matches[1] }
            }
            if (-not $want) { throw "Git for Windows did not publish a checksum for $($asset.name)" }
            $zip = Join-Path $env:TEMP $asset.name
            Invoke-WebRequest $asset.browser_download_url -OutFile $zip -UseBasicParsing
            $got = (Get-FileHash $zip -Algorithm SHA256).Hash
            if ($got -ne $want.ToUpper()) { Remove-Item $zip -ErrorAction SilentlyContinue; throw "the git download is damaged (checksum mismatch); run this again" }
            $gitDir = Join-Path $env:LOCALAPPDATA "Programs\MinGit"
            if (Test-Path $gitDir) { Remove-Item $gitDir -Recurse -Force }
            Expand-Archive $zip -DestinationPath $gitDir -Force
            Remove-Item $zip -ErrorAction SilentlyContinue
            $gitCmd = Join-Path $gitDir "cmd"
            $env:Path = "$gitCmd;$env:Path"
            # For new terminals too: the user's own PATH, keeping its registry type so entries
            # such as %USERPROFILE%\... keep expanding.
            $key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey("Environment", $true)
            $old = $key.GetValue("Path", "", "DoNotExpandEnvironmentNames")
            $kind = if ($old) { $key.GetValueKind("Path") } else { [Microsoft.Win32.RegistryValueKind]::ExpandString }
            if (-not (($old -split ";") -contains $gitCmd)) {
                $new = (($old.TrimEnd(";"), $gitCmd) | Where-Object { $_ }) -join ";"
                $key.SetValue("Path", $new, $kind)
            }
            $key.Close()
            if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "git was unpacked to $gitDir but does not run" }
            Write-Host "installed (Git for Windows $($release.tag_name), for you only)"
        } catch {
            Write-Host "FAILED" -ForegroundColor Red
            Write-Host ""
            Write-Host "  What went wrong: $($_.Exception.Message)"
            Write-Host "  You can install git yourself (https://git-scm.com/download/win), then paste the same line again."
            return
        }
    }

    # -- 2. MUIOGO-AI ----------------------------------------------------------------------
    Write-Host -NoNewline "  MUIOGO-AI ............................................ "
    if (Test-Path (Join-Path $Target ".git")) {
        git -C $Target pull --ff-only --quiet 2>$null | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "kept as it is" -ForegroundColor Yellow
            Write-Host "       note: $Shown has changes of its own, so it was not updated."
        } else {
            Write-Host "up to date ($Shown)"
        }
    } elseif (Test-Path $Target) {
        Write-Host "FAILED" -ForegroundColor Red
        Write-Host ""
        Write-Host "  What went wrong: $Target already exists and is not a copy of MUIOGO-AI."
        Write-Host "  Move or rename it, then paste the same line again."
        return
    } else {
        git clone --quiet --branch $Branch $Repo $Target 2>$null | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "FAILED" -ForegroundColor Red
            Write-Host ""
            Write-Host "  What went wrong: could not download MUIOGO-AI from $Repo. Check the internet connection,"
            Write-Host "  then paste the same line again."
            return
        }
        Write-Host "downloaded ($Shown)"
    }

    # -- 3. the installer ------------------------------------------------------------------
    if (-not $InstallerArgs -or $InstallerArgs.Count -eq 0) { $InstallerArgs = @("--country", "PHL") }
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $Target "scripts\install.ps1") @InstallerArgs
}

Get-MuiogoAI -InstallerArgs $args
