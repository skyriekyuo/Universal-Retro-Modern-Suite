![Universal Sunset Banner](assets/sunset_banner.gif)

# Universal Retro & Modern Handheld Suite

Standardized 19-system Roms/, BIOS/, Saves/, and Wallpapers/ (640x480 + 1920x1080) generator for **Steam Deck / ROG Ally (EmuDeck / RetroBat)**, **Miyoo Mini (OnionOS)**, **Anbernic (muOS / Knulli)**, and **Retroid / Odin (ES-DE)**.

## Quick Start
1. Run .\scripts\deploy_universal.ps1 -TargetDrive E: (replace E: with your SD card drive letter).
2. Place your own legally dumped ROMs and BIOS files into Roms/<system>/ and BIOS/.

## Disclaimer
Contains zero copyrighted ROMs, BIOS files, or commercial game assets.

## Complete Step-by-Step Guide, Cheats & Best-Only Games
Read **[COMPLETE_MASTER_GUIDE.md](COMPLETE_MASTER_GUIDE.md)** for dummy-proof setup steps, cheat plugins, overclocking tips, and curated best-only game lists.


## Universal Zero-Data, Zero-Admin Console Streaming
See [ZERO_DATA_TRANSFER_METHODS.md](ZERO_DATA_TRANSFER_METHODS.md) and run `ZeroData-Universal-Streamer.ps1` (global alias `stream`) to deduplicate files by SHA-256 and stream them over an offline hotspot without Admin rights.







## Wireless Over-The-Air (OTA) Firmware & Homebrew Updates (`update`)
Update custom firmware and core receiver apps wirelessly over your local Wi-Fi or 2.4 GHz Windows Mobile Hotspot **without removing SD cards** and **without affecting installed games, saves, or themes**:

1. **Open the FTP receiver on your console:**
   - **Nintendo 3DS / 2DS:** Launch **ftpd** (port `5000`).
   - **Nintendo Switch:** Open **DBI** -> **Run FTP server** (port `6000`).
   - **PS Vita:** Open **VitaShell** and press **Select** (port `1337`).
2. **Run `update` in PowerShell:**
   ```powershell
   update                 # Auto-detects any active console on your hotspot/LAN and updates CFW
   update -Console 3DS    # Targets Nintendo 3DS (updates Luma3DS boot.firm & boot.3dsx)
   update -Console Switch # Targets Nintendo Switch (updates Atmosphere)
   update -Console Vita   # Targets PS Vita (stages latest VitaShell.vpk)
   ```
3. **Reboot the console:** Your games, save data, and Home Menu layout remain 100% untouched.
