$ErrorActionPreference = "Stop"

$DotfilesDir = Split-Path $MyInvocation.MyCommand.Path -Parent

$StartupDir = Join-Path `
    $env:APPDATA `
    "Microsoft\Windows\Start Menu\Programs\Startup"

$Apps = @{
    nvim = @(
        @{
            Source = "nvim"
            Target = "$env:USERPROFILE\AppData\Local\nvim"
        }
    )
    powershell = @(
        @{
            Source = "powershell\profile.ps1"
            Target = $PROFILE
        }
    )
    wezterm = @(
        @{
            Source = "wezterm\wezterm.lua"
            Target = "$env:USERPROFILE\.wezterm.lua"
        }
    )
    autohotkey = @(
        @{
            Source = "autohotkey\user_config.ahk"
            Target = "$StartupDir\user_config.ahk"
        },
        @{
            Source = "autohotkey\desktop_switcher.ahk"
            Target = "$StartupDir\desktop_switcher.ahk"
        }
    )
}

function Show-SupportedApps {
    Write-Host ""
    Write-Host "Supported apps:"
    Write-Host ""

    $Apps.Keys |
        Sort-Object |
        ForEach-Object {
            Write-Host "  $_"
        }

    Write-Host ""
}

function Install-App {
    param([string]$Name)

    if (-not $Apps.ContainsKey($Name)) {

        Write-Host ""
        Write-Host "ERROR:"
        Write-Host "'$Name' is not supported in Windows."

        Show-SupportedApps
        exit 1
    }

    foreach ($Entry in $Apps[$Name]) {
        $Source = Join-Path $DotfilesDir $Entry.Source
        $Target = $Entry.Target

        if (-not (Test-Path $Source)) {
            throw "No existe '$Source'"
        }

        $Parent = Split-Path $Target -Parent

        if ($Parent) {

            New-Item `
                -ItemType Directory `
                -Force `
                -Path $Parent | Out-Null
        }

        if (Test-Path $Target) {

            Remove-Item `
                -Force `
                -Recurse `
                $Target
        }

        $IsDirectory = Test-Path `
            $Source `
            -PathType Container

        if ($IsDirectory) {

            New-Item `
                -ItemType Junction `
                -Path $Target `
                -Target $Source | Out-Null

            Write-Host "[OK] $Name -> $Target (junction)"
        }
        else {

            New-Item `
                -ItemType HardLink `
                -Path $Target `
                -Target $Source | Out-Null

            Write-Host "[OK] $Name -> $Target (hardlink)"
        }
    }
}

function Remove-App {
    param([string]$Name)

    if (-not $Apps.ContainsKey($Name)) {

        Write-Host ""
        Write-Host "ERROR:"
        Write-Host "'$Name' is not supported in Windows"

        Show-SupportedApps
        exit 1
    }

    foreach ($Entry in $Apps[$Name]) {
        $Target = $Entry.Target

        if (Test-Path $Target) {
            Remove-Item `
                -Force `
                -Recurse `
                $Target
        }

        Write-Host "[OK] removed -> $Target"
    }
}

if ($args.Count -eq 0) {

    Write-Host ""
    Write-Host "Use:"
    Write-Host "  .\install.ps1 <app>"
    Write-Host "  .\install.ps1 all"
    Write-Host "  .\install.ps1 remove <app>"
    Write-Host "  .\install.ps1 remove all"

    Show-SupportedApps

    exit 1
}

if ($args[0] -eq "remove") {

    if ($args.Count -lt 2) {

        Write-Host ""
        Write-Host "ERROR: specify app."
        Write-Host ""
        Write-Host "Use:"
        Write-Host "  .\install.ps1 remove <app>"
        Write-Host "  .\install.ps1 remove all"

        exit 1
    }

    if ($args[1] -eq "all") {

        foreach ($App in ($Apps.Keys | Sort-Object)) {
            Remove-App $App
        }

    } else {

        Remove-App $args[1]
    }

}
else {

    if ($args[0] -eq "all") {

        foreach ($App in ($Apps.Keys | Sort-Object)) {
            Install-App $App
        }

    } else {

        Install-App $args[0]
    }
}
