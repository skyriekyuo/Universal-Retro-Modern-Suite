param([string]$TargetDrive = "E:")
if(-not (Test-Path "$TargetDrive\")){throw "Target drive $TargetDrive not found! Pass -TargetDrive D: (or your SD letter)."}
$systems = @("nes","snes","n64","gc","wii","wiiu","gb","gbc","gba","nds","3ds","psx","ps2","psp","dreamcast","saturn","megadrive","arcade","neogeo")
$systems | ForEach-Object { New-Item "$TargetDrive\Roms\$_" -ItemType Directory -Force | Out-Null }
New-Item "$TargetDrive\BIOS","$TargetDrive\Saves","$TargetDrive\Wallpapers" -ItemType Directory -Force | Out-Null
py "$PSScriptRoot\build_universal_art.py" "$TargetDrive\"
Write-Host "Universal Retro & Modern ROM/BIOS structure ready on $TargetDrive!" -ForegroundColor Green
