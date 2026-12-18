# Web Browsers

winget install -e --id Google.Chrome

winget install -e --id Mozilla.Firefox

# Dev

winget install -e --id Microsoft.VisualStudioCode

winget install -e --id Microsoft.WSL
wsl --install

winget install -e --id Google.AndroidStudio

winget install -e --id MongoDB.Compass.Full

# Communication

winget install -e --id SlackTechnologies.Slack

winget install -e --id Discord.Discord

# Productivity

winget install -e --id splode.pomotroid

# Accessories

winget install -e --id SteelSeries.GG

winget install -e --id RazerInc.RazerInstaller.Synapse4

# Livestreaming

winget install -e --id OBSProject.OBSStudio

winget install -e --id Elgato.Studio

winget install --id dev47apps.DroidCam

winget install --id ByteDance.CapCut -e

# Play

winget install -e --id Valve.Steam

winget install -e --id EpicGames.EpicGamesLauncher

winget install -e --id PlayStation.PlayStationAccessories

winget install --id Spotify.Spotify

# Uninstalls

Get-AppxPackage *Microsoft.Copilot* | Remove-AppxPackage

# Config Operating System

Set-ItemProperty -Path "HKCU:\Software\Microsoft\Clipboard" -Name "EnableClipboardHistory" -Value 1 -Type DWord

Set-Service w32time -StartupType Automatic
w32tm /resync

DisplaySwitch.exe /extend

Set-Service w32time -StartupType Automatic # Run Windows PowerShell as Administrator
