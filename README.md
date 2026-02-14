# 🎨 Pretty Shell

> Beautiful and optimized terminal configuration for Bash (Ubuntu/WSL) and PowerShell

A complete shell configuration suite featuring **Oh-My-Posh** custom themes, **Conda integration** with lazy loading, and productivity aliases. Works seamlessly on Linux, WSL, and Windows PowerShell.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20WSL%20%7C%20Windows-lightgrey)

## ✨ Features

- 🎨 **Custom Oh-My-Posh Theme** - Beautiful, fast, and informative prompt
- 🐍 **Conda Integration** - Smart initialization with lazy loading (no startup delays)
- 🔄 **GitHub User Switcher** - Quick switching between multiple GitHub accounts
- 🐧 **Linux-style Aliases** - Familiar commands on both platforms
- ⚡ **Optimized Performance** - Carefully tuned for fast shell startup
- 🎯 **One-Command Setup** - Automated installation scripts

## 🖼️ Preview

The custom theme displays:
- **Python/Conda environment** indicator
- **Username** with a heart symbol
- **Current directory** path
- **Git branch** and status
- Beautiful color scheme with powerline symbols

## 🚀 Quick Start

### For Ubuntu/WSL (Bash)

```bash
curl -fsSL https://raw.githubusercontent.com/alejandrolmeida/pretty-shell/main/scripts/setup-ubuntu.sh | bash
```

Or download and run manually:

```bash
git clone https://github.com/alejandrolmeida/pretty-shell.git
cd pretty-shell
chmod +x scripts/setup-ubuntu.sh
./scripts/setup-ubuntu.sh
```

### For Windows (PowerShell)

Open PowerShell as Administrator and run:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/alejandrolmeida/pretty-shell/main/scripts/install-powershell-config.ps1" -OutFile "$env:TEMP\install.ps1"
& "$env:TEMP\install.ps1"
```

Or download and run manually:

```powershell
git clone https://github.com/alejandrolmeida/pretty-shell.git
cd pretty-shell
.\scripts\install-powershell-config.ps1
```

## 📦 What Gets Installed

### Core Components

1. **Oh-My-Posh** - Modern prompt theme engine
2. **Nerd Fonts** - For beautiful icons and symbols
3. **Miniconda3** - Lightweight Python distribution manager
4. **Custom Theme** - The `almeida.omp.json` theme file

### Bash (Ubuntu/WSL) Additional Features

- **GitHub User Switcher** - Script to manage multiple GitHub profiles
- **azurecli Conda Environment** - Pre-configured Python 3.11 environment
- Aliases: `ll`, `la`
- Auto-activation of conda environment

### PowerShell Additional Features

- **Lazy Conda Loading** - Conda only initializes when you use it
- Aliases: `ll`, `la`
- Optimized startup time
- Telemetry opt-out

## 🎨 Theme Customization

The custom theme file is located at:
- **Linux/WSL**: `/usr/local/share/omp-templates/almeida.omp.json`
- **Windows**: `%USERPROFILE%\.config\omp\almeida.omp.json`

Color Palette:
- 🔵 **Sky Blue** (`#5CA8BB` / `#11A8CD`) - Python/Conda environment
- 💜 **Plum/Magenta** (`#9A348E` / `#BC3FBC`) - Username
- 💗 **Blush/Light Magenta** (`#DA627D` / `#D670D6`) - Current path
- 🍊 **Salmon** (`#FCA17D`) - Git information

Edit the JSON file to customize colors, segments, or add new features.

## 🛠️ Manual Configuration

### Font Setup

After installation, install a Nerd Font for proper icon display:

```bash
# Interactive font installer
oh-my-posh font install
```

Recommended fonts:
- **CascadiaCode Nerd Font**
- **FiraCode Nerd Font**
- **JetBrainsMono Nerd Font**

Then configure your terminal to use the installed font.

### Creating Additional Conda Environments

```bash
# Create a new environment
conda create -n myenv python=3.11 -y

# Activate it
conda activate myenv
```

### GitHub User Switcher (Linux/WSL only)

Commands available after installation:

```bash
ghsetup      # Initial setup - configure your profiles
ghp          # Switch to personal profile
ghc          # Switch to company profile
ghw          # Show current Git configuration
ghls         # List all configured profiles
```

## 📚 Documentation

Detailed setup guides are available in the [docs](docs/) directory:

- [Ubuntu/WSL Setup Guide](docs/ubuntu-setup-metaprompt.md) - Comprehensive Linux installation
- [PowerShell Setup Guide](docs/powershell-setup-metaprompt.md) - Detailed Windows configuration

## 🔧 Troubleshooting

### Oh-My-Posh not found after installation

**Linux/WSL:**
```bash
export PATH="$PATH:/usr/local/bin"
# Or restart your shell
```

**Windows:**
Close and reopen PowerShell as Administrator.

### Icons not displaying correctly

Install a Nerd Font:
```bash
oh-my-posh font install
```
Then configure your terminal emulator to use the font.

### Conda is slow on startup (PowerShell)

The PowerShell script uses lazy loading by default. Conda only initializes when you first use the `conda` command.

### Permission denied on scripts

**Linux/WSL:**
```bash
chmod +x scripts/*.sh
```

**Windows:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 🤝 Contributing

Contributions are welcome! Feel free to:

- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

## 📄 License

MIT License - feel free to use this configuration for personal or commercial projects.

## 🙏 Acknowledgments

- [Oh-My-Posh](https://ohmyposh.dev/) - The amazing prompt theme engine
- [Nerd Fonts](https://www.nerdfonts.com/) - Patched fonts with icons
- [Conda](https://docs.conda.io/) - Package and environment manager

## 📞 Support

If you find this project helpful, please ⭐ star it on GitHub!

For issues or questions, please [open an issue](https://github.com/alejandrolmeida/pretty-shell/issues).

---

**Made with ❤️ by [almeida](https://github.com/alejandrolmeida)**
