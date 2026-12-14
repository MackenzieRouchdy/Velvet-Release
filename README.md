# Velvet

This repository is where you download Velvet. It holds no source code.

## Install on macOS

Velvet runs on Macs with Apple Silicon (M1 or later).

1. Open [Releases](https://github.com/MackenzieRouchdy/Velvet-Release/releases/latest).
2. Download `Velvet-<version>-macos-arm64.dmg`.
3. Open the `.dmg` and drag **Velvet** into **Applications**.
4. Start Velvet from Applications.

The Mac app is signed and notarized by Apple, so macOS opens it without a warning.

## Install on Windows

Velvet runs on Windows on x64 and ARM64 PCs. The installer installs for your user only and does not need administrator rights.

1. Open [Releases](https://github.com/MackenzieRouchdy/Velvet-Release/releases/latest).
2. Download the installer for your PC. To see which one you need, open **Settings → System → About** and look at **System type**:
   - "x64-based processor": `Velvet-<version>-windows-x64-setup.exe` (most PCs, Intel or AMD),
   - "ARM-based processor": `Velvet-<version>-windows-arm64-setup.exe` (ARM PCs, such as Snapdragon laptops).
3. Run the installer.

The Windows installer is not signed yet, so Windows may warn you:

- **Edge says the file "isn't commonly downloaded".** Hover over the download, click **⋯**, then **Keep**, then **Show more** and **Keep anyway**.
- **Windows says "Windows protected your PC".** Click **More info**, then **Run anyway**.

### If the download fails in Edge

Edge can stop the download with "Couldn't download - Virus scan failed". This happens when Microsoft Defender cannot finish its check of a new file. It does not mean a virus was found. The retry button does not help, because the download link has expired by then. Download the installer with PowerShell instead:

1. On the release page, right-click the installer for your PC and choose **Copy link**.
2. Open **PowerShell** from the Start menu.
3. Run this, with the copied link in place of `<link>`:

   ```powershell
   Invoke-WebRequest -Uri "<link>" -OutFile "$env:USERPROFILE\Downloads\Velvet-setup.exe"
   Start-Process "$env:USERPROFILE\Downloads\Velvet-setup.exe"
   ```

The first line downloads the installer to your Downloads folder, and the second runs it. Microsoft Defender still scans the file when it runs.

## Update

Download the newest installer from Releases and run it, or on macOS replace the app in Applications.

## Report a problem

Open [a bug report](https://github.com/MackenzieRouchdy/Velvet-Release/issues/new?template=bug.yml) and fill in the form. Reports are public, so leave out passwords, keys, tokens and private code.
