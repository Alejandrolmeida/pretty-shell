#Requires -Version 5.1
<#
.SYNOPSIS
    Script de instalación automática para configurar PowerShell con Oh-My-Posh y Conda
.DESCRIPTION
    Este script instala y configura automáticamente:
    - Oh-My-Posh para un prompt personalizado y optimizado
    - Miniconda3 con lazy loading (no ralentiza el inicio)
    - Tema personalizado 'almeida' optimizado para velocidad
    - Aliases estilo Linux (ll, la)
.NOTES
    Autor: almeida
    Fecha: Febrero 2026
    Versión: 2.0 (Optimizado para rendimiento)
#>

[CmdletBinding()]
param(
    [Parameter(HelpMessage = "Omitir instalación de Oh-My-Posh si ya está instalado")]
    [switch]$SkipOhMyPosh,
    
    [Parameter(HelpMessage = "Omitir instalación de Miniconda si ya está instalado")]
    [switch]$SkipMiniconda,
    
    [Parameter(HelpMessage = "No abrir nueva ventana de terminal al finalizar")]
    [switch]$NoRestart
)

# Colores para mensajes
function Write-Step {
    param([string]$Message)
    Write-Host "`n🔹 $Message" -ForegroundColor Cyan
}

function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠️  $Message" -ForegroundColor Yellow
}

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

# Banner
Clear-Host
Write-Host @"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║   🚀 Configuración Optimizada de PowerShell              ║
║   Oh-My-Posh + Miniconda (Lazy) + Aliases Linux         ║
║   Versión 2.0 - Rápida y Bonita                         ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
"@ -ForegroundColor Magenta

Start-Sleep -Seconds 1

# Verificar permisos
Write-Step "Verificando permisos..."
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Warning "No se ejecuta como administrador. Algunas instalaciones pueden requerir permisos elevados."
    Write-Host "Continuando de todos modos..." -ForegroundColor Gray
}

# 1. Instalar Oh-My-Posh
if (-not $SkipOhMyPosh) {
    Write-Step "Verificando Oh-My-Posh..."
    $ohMyPoshInstalled = Get-Command oh-my-posh -ErrorAction SilentlyContinue
    
    if ($ohMyPoshInstalled) {
        Write-Success "Oh-My-Posh ya está instalado (versión: $((oh-my-posh --version)))"
    }
    else {
        Write-Step "Instalando Oh-My-Posh..."
        try {
            winget install JanDeDobbeleer.OhMyPosh -s winget --accept-source-agreements --accept-package-agreements
            Write-Success "Oh-My-Posh instalado correctamente"
        }
        catch {
            Write-Error "Error instalando Oh-My-Posh: $_"
        }
    }
}

# 2. Instalar Miniconda
if (-not $SkipMiniconda) {
    Write-Step "Verificando Miniconda..."
    $condaPath = "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe"
    
    if (Test-Path $condaPath) {
        Write-Success "Miniconda ya está instalado"
    }
    else {
        Write-Step "Instalando Miniconda3..."
        Write-Warning "Esta instalación puede tardar varios minutos..."
        try {
            winget install Anaconda.Miniconda3 --accept-source-agreements --accept-package-agreements
            Write-Success "Miniconda instalado correctamente"
            
            # Inicializar conda
            if (Test-Path $condaPath) {
                Write-Step "Inicializando Conda en PowerShell..."
                & $condaPath init powershell | Out-Null
                Write-Success "Conda inicializado"
            }
        }
        catch {
            Write-Error "Error instalando Miniconda: $_"
        }
    }
}

# 3. Crear directorio de temas
Write-Step "Configurando directorio de temas..."
$themeDir = "$env:USERPROFILE\.config\omp"
if (-not (Test-Path $themeDir)) {
    New-Item -Path $themeDir -ItemType Directory -Force | Out-Null
    Write-Success "Directorio de temas creado: $themeDir"
}
else {
    Write-Success "Directorio de temas ya existe"
}

# 4. Crear archivo de tema
Write-Step "Creando tema personalizado 'almeida.omp.json'..."
$themeFile = "$themeDir\almeida.omp.json"

# Verificar si ya existe
if (Test-Path $themeFile) {
    $overwrite = Read-Host "El archivo de tema ya existe. ¿Sobrescribir? (S/N)"
    if ($overwrite -ne 'S' -and $overwrite -ne 's') {
        Write-Warning "Se conservó el tema existente"
        $createTheme = $false
    }
    else {
        $createTheme = $true
    }
}
else {
    $createTheme = $true
}

if ($createTheme) {
    $themeContent = @'
{
  "$schema": "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/schema.json",
  "palette": {
    "cyan": "#11A8CD",
    "magenta": "#BC3FBC",
    "light_magenta": "#D670D6"
  },
  "blocks": [
    {
      "alignment": "left",
      "segments": [
        {
          "background": "p:cyan",
          "foreground": "#FFFFFF",
          "leading_diamond": "\ue0b6",
          "style": "diamond",
          "template": " {{ if .Env.CONDA_DEFAULT_ENV }}{{ .Env.CONDA_DEFAULT_ENV }}{{ else }}base{{ end }} ",
          "trailing_diamond": "\ue0b0",
          "type": "text"
        },
        {
          "background": "p:magenta",
          "foreground": "#FFFFFF",
          "powerline_symbol": "\ue0b0",
          "style": "powerline",
          "template": " \u2665 {{ .UserName }} ",
          "type": "session"
        },
        {
          "background": "p:light_magenta",
          "foreground": "#FFFFFF",
          "powerline_symbol": "\ue0b0",
          "properties": {
            "style": "folder"
          },
          "style": "powerline",
          "template": " {{ .Path }} ",
          "type": "path"
        },
        {
          "background": "#FCA17D",
          "foreground": "#FFFFFF",
          "powerline_symbol": "\ue0b0",
          "properties": {
            "branch_icon": "",
            "fetch_status": false
          },
          "style": "powerline",
          "template": " {{ .HEAD }} ",
          "type": "git"
        }
      ],
      "type": "prompt"
    }
  ],
  "final_space": true,
  "version": 2
}
'@
    
    $themeContent | Out-File -FilePath $themeFile -Encoding UTF8
    Write-Success "Tema personalizado creado: $themeFile"
}

# 5. Configurar perfil de PowerShell
Write-Step "Configurando perfil de PowerShell..."

# Verificar si existe el perfil
if (-not (Test-Path $PROFILE)) {
    New-Item -Path $PROFILE -Type File -Force | Out-Null
    Write-Success "Archivo de perfil creado: $PROFILE"
}

# Leer contenido actual del perfil
$profileContent = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue

# Verificar si Oh-My-Posh ya está en el perfil
if ($profileContent -notmatch "oh-my-posh init") {
    Write-Step "Agregando configuración completa al perfil..."
    $profileConfig = @"
# ========================================
# Oh-My-Posh - Tema Personalizado
# ========================================
oh-my-posh init pwsh --config "`$env:USERPROFILE\.config\omp\almeida.omp.json" | Invoke-Expression

# ========================================
# Conda - Carga Perezosa (Lazy Loading)
# ========================================
`$global:CondaInitialized = `$false

function Initialize-Conda {
    if (-not `$global:CondaInitialized) {
        `$condaPath = Get-ChildItem "`$env:USERPROFILE\miniconda3","`$env:USERPROFILE\AppData\Local\miniconda3","C:\ProgramData\miniconda3" -ErrorAction SilentlyContinue | Select-Object -First 1
        if (`$condaPath) {
            `$env:PATH = "`$condaPath\Scripts;`$(`$condaPath.FullName);`$condaPath\Library\bin;`$env:PATH"
            `$hook = "`$(`$condaPath.FullName)\shell\condabin\conda-hook.ps1"
            if (Test-Path `$hook) { . `$hook }
            `$global:CondaInitialized = `$true
        }
    }
}

function conda {
    if (-not `$global:CondaInitialized) { Initialize-Conda }
    `$exe = (Get-Command conda.exe -ErrorAction SilentlyContinue).Path
    if (`$exe) { & `$exe @args }
}

# ========================================
# Aliases al estilo Linux
# ========================================
function ll { Get-ChildItem -Force | Format-Table -AutoSize }
function la { Get-ChildItem -Force }

`$env:POWERSHELL_TELEMETRY_OPTOUT = 1
"@
    
    $profileConfig | Out-File -FilePath $PROFILE -Encoding UTF8
    Write-Success "Configuración completa agregada al perfil"
}
else {
    Write-Success "Oh-My-Posh ya está configurado en el perfil"
}

# 6. Resumen final
Write-Host "`n"
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                                                           ║" -ForegroundColor Green
Write-Host "║   ✅ Instalación Completada Exitosamente                 ║" -ForegroundColor Green
Write-Host "║                                                           ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`n📋 Resumen de instalación:" -ForegroundColor Cyan
Write-Host "  ✓ Oh-My-Posh instalado con tema optimizado" -ForegroundColor Gray
Write-Host "  ✓ Miniconda con lazy loading (no ralentiza el inicio)" -ForegroundColor Gray
Write-Host "  ✓ Tema personalizado creado (Cyan, Magenta, Git)" -ForegroundColor Gray
Write-Host "  ✓ Perfil de PowerShell configurado" -ForegroundColor Gray
Write-Host "  ✓ Aliases Linux añadidos (ll, la)" -ForegroundColor Gray

Write-Host "`n📌 Próximos pasos:" -ForegroundColor Yellow
Write-Host "  1. Instala una Nerd Font para ver los iconos correctamente:" -ForegroundColor Gray
Write-Host "     oh-my-posh font install" -ForegroundColor White
Write-Host "  2. Configura la fuente en tu terminal (CascadiaCode Nerd Font o FiraCode Nerd Font)" -ForegroundColor Gray
Write-Host "  3. Cierra este terminal y abre uno nuevo para ver los cambios" -ForegroundColor Gray

Write-Host "`n🔍 Nuevos comandos disponibles:" -ForegroundColor Yellow
Write-Host "  ll        - Lista archivos con detalles (como ls -la)" -ForegroundColor White
Write-Host "  la        - Lista todos los archivos incluidos ocultos" -ForegroundColor White
Write-Host "  conda     - Se carga automáticamente cuando lo uses (lazy loading)" -ForegroundColor White

Write-Host "`n🧪 Verificación rápida:" -ForegroundColor Yellow
Write-Host "  oh-my-posh --version" -ForegroundColor White
Write-Host "  conda --version" -ForegroundColor White
Write-Host "  ll" -ForegroundColor White

# Preguntar si desea abrir nuevo terminal
if (-not $NoRestart) {
    Write-Host "`n"
    $openNew = Read-Host "¿Deseas abrir un nuevo terminal ahora para ver los cambios? (S/N)"
    if ($openNew -eq 'S' -or $openNew -eq 's') {
        Start-Process pwsh
        Write-Success "Nueva ventana de PowerShell abierta"
    }
}

Write-Host "`n¡Disfruta tu PowerShell optimizado! 🎉" -ForegroundColor Magenta
Write-Host "⚡ Conda con lazy loading = Sin lentitud al iniciar" -ForegroundColor Green
Write-Host "🎨 Tema optimizado = Rápido y bonito" -ForegroundColor Green
Write-Host "`n" -ForegroundColor White
