# Copie les configs multiplateformes aux emplacements attendus sous Windows.
# Un fichier existant et different est d'abord sauvegarde en .bak-<date>.
$ErrorActionPreference = 'Stop'

$sublime = 'sublime-text\.config\sublime-text\Packages\User'
$files = [ordered]@{
    'wezterm\.wezterm.lua'                       = "$env:USERPROFILE\.wezterm.lua"
    'starship\.config\starship.toml'             = "$env:USERPROFILE\.config\starship.toml"
    'nushell\.config\nushell\config.nu'          = "$env:APPDATA\nushell\config.nu"
    'nushell\.config\nushell\env.nu'             = "$env:APPDATA\nushell\env.nu"
    "$sublime\Preferences.sublime-settings"      = "$env:APPDATA\Sublime Text\Packages\User\Preferences.sublime-settings"
    "$sublime\Package Control.sublime-settings"  = "$env:APPDATA\Sublime Text\Packages\User\Package Control.sublime-settings"
}
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

foreach ($entry in $files.GetEnumerator()) {
    $source = Join-Path $PSScriptRoot $entry.Key
    $target = $entry.Value
    New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null

    if (Test-Path -LiteralPath $target) {
        if ((Get-FileHash -LiteralPath $source).Hash -eq (Get-FileHash -LiteralPath $target).Hash) {
            Write-Host "Inchange : $target"
            continue
        }
        Copy-Item -LiteralPath $target -Destination "$target.bak-$stamp"
    }
    Copy-Item -LiteralPath $source -Destination $target -Force
    Write-Host "Copie    : $target"
}
