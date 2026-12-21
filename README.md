<p align="center">
  <img src="assets/banner.png" alt="SVCAPTION" width="100%">
</p>

# svcaption

A lightweight CLI tool written in **Go** that displays customizable text captions in the terminal.

It accepts command-line flags to configure the caption title and frame color.

## Usage

```bash
svcap -cap=TITLE -color=green
svcap -cap=TITLE
svcap -h
```

- `-cap` — caption text (default: `Caption`).
- `-color` — caption color (default: `white`).

## Installation

**Windows**
```powershell
.\install.bat
```

**Linux / macOS**
```bash
chmod +x install.sh
./install.sh
```
## Uninstallation

**Windows**
```powershell
.\uninstall.bat
```

**Linux / macOS**
```bash
chmod +x uninstall.sh
./uninstall.sh
```
