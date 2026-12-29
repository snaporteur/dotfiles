# dotfiles

| Dossier | Linux | macOS | Windows |
| --- | --- | --- | --- |
| `wezterm` | `~/.wezterm.lua` | `~/.wezterm.lua` | `%USERPROFILE%\.wezterm.lua` |
| `starship` | `~/.config/starship.toml` | `~/.config/starship.toml` | `%USERPROFILE%\.config\starship.toml` |
| `nushell` | `~/.config/nushell` | `~/Library/Application Support/nushell` | `%APPDATA%\nushell` |
| `sublime-text` | `~/.config/sublime-text/Packages/User` | `~/Library/Application Support/Sublime Text/Packages/User` | `%APPDATA%\Sublime Text\Packages\User` |
| `hypr`, `waybar`, `zsh` | via Stow | – | – |

## Windows

Prérequis : WezTerm, Nushell, Starship et Sublime Text, avec `nu`, `starship`
et `subl` accessibles dans le `PATH` (le dossier d'installation de Sublime Text
est à ajouter à la main si `subl` est introuvable). Package Control doit être
installé dans Sublime Text pour récupérer le thème Gruvbox.

```powershell
git clone https://github.com/snaporteur/dotfiles.git
cd dotfiles
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Le script copie les fichiers et sauvegarde ceux qu'il remplace. Il est à
relancer après chaque `git pull`.

## Linux

```bash
./autostow.sh
```
