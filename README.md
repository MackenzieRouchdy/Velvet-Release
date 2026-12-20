# Velvet

Velvet is a desktop app for AI coding agents that work inside limits you set. Website: **[velvetcode.dev](https://velvetcode.dev/)**

This repository is where you download Velvet. It holds no source code.

## Install on macOS

Velvet runs on Macs with Apple Silicon (M1 or later).

1. Open [Releases](https://github.com/MackenzieRouchdy/Velvet-Release/releases/latest).
2. Download `Velvet-<version>-macos-arm64.dmg`.
3. Open the `.dmg` and drag **Velvet** into **Applications**.
4. Start Velvet from Applications.

The Mac app is signed and notarized by Apple, so macOS opens it without a warning.

## Install on Windows

Velvet runs on Windows on x64 and ARM64 PCs. It installs for your user only and does not need administrator rights.

### The quick way

Open **PowerShell** from the Start menu, paste this line and press Enter:

```powershell
irm https://raw.githubusercontent.com/MackenzieRouchdy/Velvet-Release/main/install.ps1 | iex
```

It downloads the newest release for your PC (x64 or ARM64), installs it and starts Velvet. The newest release can be a test version (a pre-release). You can read what the command runs in [install.ps1](install.ps1). To update, quit Velvet and run the same line again.

### By hand

1. Open [Releases](https://github.com/MackenzieRouchdy/Velvet-Release/releases).
2. Download the installer for your PC. To see which one you need, open **Settings → System → About** and look at **System type**:
   - "x64-based processor": `Velvet-<version>-windows-x64-setup.exe` (most PCs, Intel or AMD),
   - "ARM-based processor": `Velvet-<version>-windows-arm64-setup.exe` (ARM PCs, such as Snapdragon laptops).
3. Run the installer.

The Windows installer is not signed yet, so Windows may warn you:

- **Edge says the file "isn't commonly downloaded".** Hover over the download, click **⋯**, then **Keep**, then **Show more** and **Keep anyway**.
- **Windows says "Windows protected your PC".** Click **More info**, then **Run anyway**.
- **Edge says "Couldn't download - Virus scan failed".** Microsoft Defender could not finish its check of a new file. It does not mean a virus was found. Use the quick way above instead.

## Update

On Windows, quit Velvet and run the quick install line again, or download the newest installer from Releases and run it. On macOS, download the newest `.dmg` and replace the app in Applications.

## Report a problem

Open [a bug report](https://github.com/MackenzieRouchdy/Velvet-Release/issues/new?template=bug.yml) and fill in the form. Reports are public, so leave out passwords, keys, tokens and private code.
