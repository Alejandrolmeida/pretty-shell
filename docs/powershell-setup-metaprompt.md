# 🎯 METAPROMPT: Configurar PowerShell igual que Bash WSL

## 📋 Objetivo
Configurar PowerShell en Windows para que tenga exactamente la misma apariencia visual que el entorno Bash en WSL, con Oh-My-Posh y Conda completamente integrados.

## ⚡ Requisitos Previos
- Windows 10/11 con PowerShell 5.1+ (preferiblemente PowerShell 7+)
- Conexión a Internet para descargar paquetes
- Permisos de administrador (opcional, pero recomendado)

---

## 🚀 Instalación Completa desde Cero

### 1. Instalar Oh-My-Posh

```powershell
# Instalar Oh-My-Posh usando winget
winget install JanDeDobbeleer.OhMyPosh -s winget

# Verificar instalación
oh-my-posh --version
```

**Nota:** Si `oh-my-posh` no se reconoce después de la instalación, cierra y abre un nuevo terminal.

---

### 2. Instalar Miniconda3

```powershell
# Instalar Miniconda3 usando winget
winget install Anaconda.Miniconda3

# La instalación se realizará en:
# C:\Users\<TuUsuario>\AppData\Local\miniconda3
```

**Ubicación de instalación típica:**
- `C:\Users\A.almeida\AppData\Local\miniconda3`

**Inicializar Conda en PowerShell:**
```powershell
# Ejecutar después de instalar Miniconda
& "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe" init powershell

# Verificar que conda se instaló correctamente
Test-Path "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe"
```

**⚠️ IMPORTANTE:** Después de inicializar conda, **cierra y abre un nuevo terminal** para que los cambios tomen efecto.

---

### 3. Verificar y Localizar el Perfil de PowerShell

```powershell
# Verificar si existe el perfil
Test-Path $PROFILE

# Ver la ruta del perfil
$PROFILE

# Si no existe, crear el perfil
if (!(Test-Path $PROFILE)) {
    New-Item -Path $PROFILE -Type File -Force
}
```

**Ubicación típica del perfil:**
- PowerShell 7+: `C:\Users\<Usuario>\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`
- Windows PowerShell 5.1: `C:\Users\<Usuario>\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`

---

### 4. Crear el Directorio y Archivo de Tema Oh-My-Posh

**Paso A:** Crear el directorio para temas personalizados:
```powershell
New-Item -Path "$env:USERPROFILE\.config\omp" -ItemType Directory -Force
```

**Paso B:** Crear el archivo de tema `almeida.omp.json` en:
- **Ruta:** `C:\Users\A.almeida\.config\omp\almeida.omp.json`

**Contenido del tema:**
```json
{
  "$schema": "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/schema.json",
  "palette": {
    "white": "#FFFFFF",
    "tan": "#CC3802",
    "teal": "#047E84",
    "plum": "#9A348E",
    "blush": "#DA627D",
    "salmon": "#FCA17D",
    "sky": "#5CA8BB",
    "teal_blue": "#33658A"
  },
  "blocks": [
    {
      "alignment": "left",
      "segments": [
        {
          "type": "text",
          "style": "diamond",
          "leading_diamond": "\ue0b6",
          "foreground": "p:white",
          "background": "p:tan",
          "template": "{{ if .Env.PNPPSHOST }} \uf8c5 {{ .Env.PNPPSHOST }} {{ end }}"
        },
        {
          "type": "text",
          "style": "powerline",
          "foreground": "p:white",
          "background": "p:teal",
          "powerline_symbol": "\ue0b0",
          "template": "{{ if .Env.PNPPSSITE }} \uf2dd {{ .Env.PNPPSSITE }}{{ end }}"
        },
        {
          "type": "text",
          "style": "diamond",
          "trailing_diamond": "\ue0b4",
          "foreground": "p:white",
          "background": "p:teal",
          "template": "{{ if .Env.PNPPSSITE }}\u00A0{{ end }}"
        }
      ],
      "type": "rprompt"
    },
    {
      "alignment": "left",
      "segments": [
        {
          "background": "p:sky",
          "foreground": "p:white",
          "leading_diamond": "\ue0b6",
          "style": "diamond",
          "properties": {
            "fetch_virtual_env": true,
            "display_mode": "environment",
            "home_enabled": true
          },
          "template": "\ue235 {{ if .Error }}{{ .Error }}{{ else }}{{ if .Venv }}{{ .Venv }}{{ end }}{{ end }} ",
          "trailing_diamond": "\ue0b0",
          "type": "python"
        },
        {
          "background": "p:plum",
          "foreground": "p:white",
          "style": "diamond",
          "template": " \u2665 {{ .UserName }} ",
          "type": "session"
        },
        {
          "background": "p:blush",
          "foreground": "p:white",
          "powerline_symbol": "\ue0b0",
          "properties": {
            "style": "folder"
          },
          "style": "powerline",
          "template": " {{ .Path }} ",
          "type": "path"
        },
        {
          "background": "p:salmon",
          "foreground": "p:white",
          "powerline_symbol": "\ue0b0",
          "properties": {
            "branch_icon": "",
            "fetch_stash_count": true,
            "fetch_status": false,
            "fetch_upstream_icon": true
          },
          "style": "powerline",
          "template": " \u279c ({{ .UpstreamIcon }} {{ .HEAD }}{{ if gt .StashCount 0 }} \ueb4b {{ .StashCount }}{{ end }}) ",
          "type": "git"
        }
      ],
      "type": "prompt"
    }
  ],
  "final_space": true,
  "version": 2
}
```

---

### 5. Configurar el Perfil de PowerShell

Después de ejecutar `conda init powershell`, el archivo `$PROFILE` ya tendrá la inicialización de conda. Ahora necesitas agregar la configuración de Oh-My-Posh.

**Edita el archivo `$PROFILE`:**

```powershell
# Abrir el perfil en el editor
notepad $PROFILE
```

**Asegúrate de que el contenido sea similar a esto:**

```powershell
# ========================================
# Oh-My-Posh - Tema Personalizado
# ========================================
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\omp\almeida.omp.json" | Invoke-Expression

# ========================================
# Conda - Inicialización
# ========================================
#region conda initialize
# !! Contents within this block are managed by 'conda init' !!
If (Test-Path "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe") {
    (& "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe" "shell.powershell" "hook") | Out-String | ?{$_} | Invoke-Expression
}
#endregion

# ========================================
# Configuración Adicional
# ========================================
# Activar un entorno específico por defecto (opcional)
# conda activate azurecli

# Alias personalizados (opcional)
# Set-Alias -Name ll -Value Get-ChildItem
```

**Notas importantes:**
- La sección `#region conda initialize` es gestionada por `conda init` - no la modifiques manualmente
- Oh-My-Posh debe ir ANTES de la inicialización de conda para mejor rendimiento
- Puedes descomentar `conda activate <entorno>` si quieres activar un entorno por defecto

---

### 6. Aplicar Cambios

```powershell
# Recargar el perfil para aplicar cambios
. $PROFILE
```

**⚠️ Si aparecen errores:** Cierra el terminal actual y abre uno nuevo. Conda requiere un terminal nuevo después de la inicialización.

---

### 7. Instalar y Configurar Nerd Font (Opcional pero Recomendado)

Para que los iconos se vean correctamente, instala una Nerd Font:

```powershell
# Instalar fuente usando Oh-My-Posh (recomendado)
oh-my-posh font install

# Selecciona "CascadiaCode" o "FiraCode" de la lista
```

**Configurar la fuente en tu terminal:**

**Windows Terminal:**
1. Abre Settings (Ctrl + ,)
2. Ve a: Defaults → Appearance → Font face
3. Selecciona: `CascadiaCode Nerd Font` o `FiraCode Nerd Font`
4. Guarda y reinicia el terminal

**VS Code Terminal:**
1. Abre Settings (Ctrl + ,)
2. Busca: `Terminal › Integrated: Font Family`
3. Escribe: `'CascadiaCode Nerd Font'` o `'FiraCode Nerd Font'`

**PowerShell ISE:**
1. Options → Fonts
2. Selecciona la Nerd Font instalada

---

## ✅ Resultado Esperado

El prompt debería verse así:

```
🐍 azurecli  ♥ A.almeida  📁 Documents  ➜ (↑ main)
```

**Elementos visuales:**
- 🐍 **Segmento Sky (azul)**: Entorno Python/Conda activo
- ♥ **Segmento Plum (púrpura)**: Nombre de usuario
- 📁 **Segmento Blush (rosa)**: Directorio actual
- ➜ **Segmento Salmon (salmón)**: Información de Git (rama, upstream, stash)

---

## ✅ Verificación Completa

Una vez completada la configuración, ejecuta estos comandos para verificar:

```powershell
# 1. Verificar Oh-My-Posh
oh-my-posh --version
# Debe mostrar: 29.3.0 o superior

# 2. Verificar Conda
conda --version
# Debe mostrar: conda 24.x.x o superior

# 3. Verificar tema personalizado
Test-Path "$env:USERPROFILE\.config\omp\almeida.omp.json"
# Debe mostrar: True

# 4. Ver información completa de Conda
conda info

# 5. Listar entornos disponibles
conda env list

# 6. Ver contenido del perfil
Get-Content $PROFILE
```

---

## 🔧 Troubleshooting

### ❌ Problema: Oh-My-Posh no se reconoce

**Solución:**
```powershell
# 1. Verificar instalación
Get-Command oh-my-posh -ErrorAction SilentlyContinue

# 2. Si no aparece, reinstalar
winget install JanDeDobbeleer.OhMyPosh -s winget

# 3. Cerrar y abrir nuevo terminal
```

---

### ❌ Problema: Conda no se reconoce

**Soluciones:**

**Opción 1 - Reinicializar conda:**
```powershell
# Ejecutar inicialización
& "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe" init powershell

# Cerrar y abrir nuevo terminal (OBLIGATORIO)
```

**Opción 2 - Verificar ruta de instalación:**
```powershell
# Buscar conda en el sistema
Test-Path "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe"
# Si es False, conda no está instalado correctamente

# Reinstalar si es necesario
winget install Anaconda.Miniconda3
```

---

### ❌ Problema: El tema no se carga o no se ve bien

**Solución:**
```powershell
# 1. Verificar que el archivo de tema existe
Test-Path "$env:USERPROFILE\.config\omp\almeida.omp.json"

# 2. Probar el tema directamente
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\omp\almeida.omp.json"

# 3. Si hay errores en el JSON, recrear el archivo (ver sección 4)
```

---

### ❌ Problema: Los iconos aparecen como cuadrados o símbolos raros

**Causa:** Falta una Nerd Font

**Solución:**
```powershell
# Instalar Nerd Font
oh-my-posh font install

# Configurar en tu terminal (ver sección 7)
```

---

### ❌ Problema: El perfil muestra errores al iniciar

**Solución:**
```powershell
# Ver errores del perfil
. $PROFILE

# Si hay errores, editar manualmente
notepad $PROFILE

# Comparar con el ejemplo de la sección 5
```

---

### ❌ Problema: Conda se activa pero el prompt no muestra el entorno

**Causa:** El segmento Python debe detectar automáticamente conda

**Verificación:**
```powershell
# Activar un entorno
conda activate base

# El prompt debería mostrar:
# 🐍 base  ♥ usuario  carpeta
```

Si no funciona, verifica que el tema tenga el segmento `python` configurado (ver JSON en sección 4).

---

## 🎯 Crear Entornos Conda (Opcional)

```powershell
# Crear entorno con Python específico
conda create -n azurecli python=3.11

# Activar entorno
conda activate azurecli

# Instalar paquetes
conda install azure-cli

# Desactivar entorno
conda deactivate

# Listar todos los entornos
conda env list

# Eliminar entorno
conda env remove -n azurecli
```

---

## 📦 Exportar Configuración a Otro Equipo

### Método 1: Archivos Manuales

**En el equipo origen, exporta estos archivos:**

```powershell
# 1. Tema Oh-My-Posh
Copy-Item "$env:USERPROFILE\.config\omp\almeida.omp.json" -Destination ".\backup-config\"

# 2. Perfil de PowerShell
Copy-Item $PROFILE -Destination ".\backup-config\profile.ps1"

# 3. Lista de entornos conda (opcional)
conda env export > ".\backup-config\environment.yml"
```

**En el equipo destino:**

```powershell
# 1. Instalar Oh-My-Posh y Miniconda (seguir pasos 1 y 2)

# 2. Copiar tema
Copy-Item ".\backup-config\almeida.omp.json" -Destination "$env:USERPROFILE\.config\omp\"

# 3. Copiar perfil (después de ejecutar conda init)
Copy-Item ".\backup-config\profile.ps1" -Destination $PROFILE -Force

# 4. Recrear entorno conda (opcional)
conda env create -f ".\backup-config\environment.yml"
```

### Método 2: Script de Instalación Automática

Crea un archivo `install-powershell-config.ps1`:

```powershell
#Requires -Version 5.1

Write-Host "🚀 Instalando configuración de PowerShell..." -ForegroundColor Cyan

# 1. Instalar Oh-My-Posh
Write-Host "`n📦 Instalando Oh-My-Posh..." -ForegroundColor Yellow
winget install JanDeDobbeleer.OhMyPosh -s winget --silent

# 2. Instalar Miniconda
Write-Host "`n📦 Instalando Miniconda3..." -ForegroundColor Yellow
winget install Anaconda.Miniconda3 --silent

# 3. Crear directorio de temas
Write-Host "`n📁 Creando directorio de temas..." -ForegroundColor Yellow
New-Item -Path "$env:USERPROFILE\.config\omp" -ItemType Directory -Force | Out-Null

# 4. Descargar tema (si está en repositorio)
Write-Host "`n🎨 Configurando tema..." -ForegroundColor Yellow
# Aquí copiar el archivo almeida.omp.json o descargarlo de un repo

# 5. Inicializar conda
Write-Host "`n🐍 Inicializando Conda..." -ForegroundColor Yellow
if (Test-Path "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe") {
    & "$env:USERPROFILE\AppData\Local\miniconda3\Scripts\conda.exe" init powershell
}

Write-Host "`n✅ ¡Instalación completa!" -ForegroundColor Green
Write-Host "⚠️  Por favor, cierra y abre un nuevo terminal para aplicar los cambios." -ForegroundColor Yellow
```

---

## 🎨 Personalización Adicional

### Cambiar Colores del Tema

Edita el archivo `almeida.omp.json` y modifica la sección `palette`:

```json
"palette": {
  "white": "#FFFFFF",
  "tan": "#CC3802",      // Naranja rojizo
  "teal": "#047E84",     // Azul verdoso
  "plum": "#9A348E",     // Púrpura
  "blush": "#DA627D",    // Rosa
  "salmon": "#FCA17D",   // Salmón
  "sky": "#5CA8BB",      // Azul cielo
  "teal_blue": "#33658A" // Azul petróleo
}
```

### Alias Útiles para PowerShell

Agrega al final de tu `$PROFILE`:

```powershell
# Alias estilo Linux
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name grep -Value Select-String
Set-Alias -Name vim -Value notepad

# Funciones útiles
function which ($command) {
    Get-Command -Name $command -ErrorAction SilentlyContinue |
        Select-Object -ExpandProperty Path -ErrorAction SilentlyContinue
}

function touch ($file) {
    New-Item -ItemType File -Name $file -Force
}
```

---

## 📚 Recursos Adicionales

- **Oh-My-Posh Temas:** https://ohmyposh.dev/docs/themes
- **Conda Cheat Sheet:** https://docs.conda.io/projects/conda/en/latest/user-guide/cheatsheet.html
- **Nerd Fonts:** https://www.nerdfonts.com/
- **PowerShell Gallery:** https://www.powershellgallery.com/

---

## 📝 Notas Importantes

- **Ruta de instalación Miniconda:** `%USERPROFILE%\AppData\Local\miniconda3`
- **Perfil PowerShell 7+:** `%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`
- **Tema Oh-My-Posh:** `%USERPROFILE%\.config\omp\almeida.omp.json`
- **Ubicación del tema en WSL:** `/usr/local/share/omp-templates/almeida.omp.json`
- **Paleta de colores:** Basada en tonos cálidos (rosa, salmón, púrpura) y fríos (azul, teal)

---

## 🔄 Mantener Actualizado

```powershell
# Actualizar Oh-My-Posh
winget upgrade JanDeDobbeleer.OhMyPosh

# Actualizar Conda
conda update conda

# Actualizar todos los paquetes en un entorno
conda update --all

# Ver paquetes actualizables
conda list --revisions
```

---

## ⚙️ Compatibilidad

✅ **Compatible con:**
- Windows 10 (1909+)
- Windows 11
- PowerShell 5.1
- PowerShell 7.0+
- Windows Terminal
- VS Code Terminal
- PowerShell ISE

✅ **Tested on:**
- Oh-My-Posh v29.3.0
- Miniconda3 py313_25.9.1-3
- PowerShell 7.4+

---

## 📞 Soporte

Si encuentras problemas:

1. Verifica que seguiste todos los pasos en orden
2. Cierra y abre un nuevo terminal después de cada instalación
3. Revisa la sección de Troubleshooting
4. Verifica que tienes permisos de escritura en los directorios

**Comandos de diagnóstico:**

```powershell
# Información del sistema
$PSVersionTable

# Verificar ejecución de scripts
Get-ExecutionPolicy

# Si está Restricted, cambiar a RemoteSigned (como admin)
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

# Ver variables de entorno
Get-ChildItem Env:
```

---

## 📄 Licencia y Créditos

- **Oh-My-Posh:** Por Jan De Dobbeleer - MIT License
- **Conda/Miniconda:** Por Anaconda, Inc. - BSD License
- **Tema personalizado:** Basado en el entorno WSL de almeida

---

**Última actualización:** Febrero 2026  
**Versión del documento:** 2.0
