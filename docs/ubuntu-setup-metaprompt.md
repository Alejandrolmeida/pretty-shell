# 🎯 METAPROMPT: Configurar Ubuntu igual que WSL Bash

## Objetivo
Configurar un sistema Ubuntu Linux nuevo para que tenga exactamente la misma apariencia y configuración que el entorno Bash en WSL del usuario `almeida`.

## Información del Sistema Origen
- **Usuario:** almeida
- **Shell:** Bash (`/bin/bash`)
- **Sistema:** Ubuntu en WSL
- **Entorno Conda activo:** azurecli

---

## Pre-requisitos del Sistema

```bash
# Actualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar dependencias básicas
sudo apt install -y curl wget git build-essential
```

---

## 1. Instalar Oh-My-Posh

```bash
# Descargar e instalar Oh-My-Posh
curl -s https://ohmyposh.dev/install.sh | bash -s

# Verificar instalación
oh-my-posh --version
```

---

## 2. Crear el Tema Personalizado Oh-My-Posh

```bash
# Crear directorio para temas personalizados
sudo mkdir -p /usr/local/share/omp-templates

# Crear el archivo del tema
sudo tee /usr/local/share/omp-templates/almeida.omp.json > /dev/null <<'EOF'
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
EOF
```

---

## 3. Instalar Miniconda3

```bash
# Descargar instalador de Miniconda
cd ~
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh

# Instalar Miniconda
bash Miniconda3-latest-Linux-x86_64.sh -b -p $HOME/miniconda3

# Inicializar Conda para Bash
~/miniconda3/bin/conda init bash

# Limpiar instalador
rm Miniconda3-latest-Linux-x86_64.sh
```

---

## 4. Crear Entorno Conda `azurecli`

```bash
# Recargar shell para que Conda esté disponible
source ~/.bashrc

# Crear entorno azurecli con Python 3.11
conda create -n azurecli python=3.11 -y

# Activar entorno
conda activate azurecli

# Instalar Azure CLI (opcional)
pip install azure-cli
```

---

## 5. Configurar `.bashrc`

Agregar al final de `~/.bashrc`:

```bash
cat >> ~/.bashrc <<'EOF'

# ========================================
# Configuración Personalizada
# ========================================

# Alias ll mejorado
alias ll='ls -alF'

# Agregar .local/bin al PATH
export PATH="$PATH:$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"

# ========================================
# Oh-My-Posh - Prompt Personalizado
# ========================================
eval "$(oh-my-posh init bash --config /usr/local/share/omp-templates/almeida.omp.json)"

# ========================================
# Conda - Entorno por defecto
# ========================================
conda deactivate 2>/dev/null
conda activate azurecli
EOF
```

---

## 6. Configurar `.bash_aliases`

```bash
# Crear archivo de aliases
cat > ~/.bash_aliases <<'EOF'
# GitHub User Switcher aliases
alias ghp='github-switch-user personal'
alias ghc='github-switch-user company'
alias ghw='github-switch-user current'
alias ghls='github-switch-user list'
alias ghsetup='github-switch-user setup'
EOF
```

---

## 7. Instalar GitHub User Switcher Script

```bash
# Crear directorio para scripts personalizados
mkdir -p ~/.local/bin

# Crear el script github-switch-user
cat > ~/.local/bin/github-switch-user <<'SCRIPT'
#!/bin/bash

# GitHub User Switcher Script
# Script para cambiar rápidamente entre usuarios de GitHub (personal y empresa)

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Funciones de logging
log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Archivo de configuración de perfiles
CONFIG_DIR="$HOME/.github-profiles"
CONFIG_FILE="$CONFIG_DIR/profiles.conf"

# Crear directorio de configuración si no existe
mkdir -p "$CONFIG_DIR"

# Función para mostrar el usuario actual
show_current_user() {
    log_info "Configuración actual de Git:"
    echo -e "  ${CYAN}Nombre:${NC}  $(git config --global user.name || echo 'No configurado')"
    echo -e "  ${CYAN}Email:${NC}   $(git config --global user.email || echo 'No configurado')"
    echo -e "  ${CYAN}Token:${NC}   $(if [[ -n "$(git config --global github.token)" ]]; then echo '***configurado***'; else echo 'No configurado'; fi)"
}

# Función para configurar perfil personal
configure_personal() {
    log_info "Configurando perfil PERSONAL..."
    
    if [[ -f "$CONFIG_FILE" ]]; then
        source "$CONFIG_FILE"
        
        if [[ -n "$PERSONAL_NAME" && -n "$PERSONAL_EMAIL" ]]; then
            git config --global user.name "$PERSONAL_NAME"
            git config --global user.email "$PERSONAL_EMAIL"
            
            if [[ -n "$PERSONAL_TOKEN" ]]; then
                git config --global github.token "$PERSONAL_TOKEN"
            fi
            
            log_success "Perfil personal activado: $PERSONAL_NAME <$PERSONAL_EMAIL>"
            return 0
        fi
    fi
    
    log_error "No se encontró configuración de perfil personal"
    log_info "Ejecuta 'github-switch-user setup' para configurar"
    exit 1
}

# Función para configurar perfil empresa
configure_company() {
    log_info "Configurando perfil EMPRESA..."
    
    if [[ -f "$CONFIG_FILE" ]]; then
        source "$CONFIG_FILE"
        
        if [[ -n "$COMPANY_NAME" && -n "$COMPANY_EMAIL" ]]; then
            git config --global user.name "$COMPANY_NAME"
            git config --global user.email "$COMPANY_EMAIL"
            
            if [[ -n "$COMPANY_TOKEN" ]]; then
                git config --global github.token "$COMPANY_TOKEN"
            fi
            
            log_success "Perfil empresa activado: $COMPANY_NAME <$COMPANY_EMAIL>"
            return 0
        fi
    fi
    
    log_error "No se encontró configuración de perfil empresa"
    log_info "Ejecuta 'github-switch-user setup' para configurar"
    exit 1
}

# Función para listar perfiles
list_profiles() {
    if [[ -f "$CONFIG_FILE" ]]; then
        source "$CONFIG_FILE"
        
        log_info "Perfiles configurados:"
        
        if [[ -n "$PERSONAL_NAME" ]]; then
            echo -e "  ${CYAN}Personal:${NC} $PERSONAL_NAME <$PERSONAL_EMAIL>"
        fi
        
        if [[ -n "$COMPANY_NAME" ]]; then
            echo -e "  ${CYAN}Empresa:${NC}  $COMPANY_NAME <$COMPANY_EMAIL>"
        fi
        
        echo ""
        show_current_user
    else
        log_warning "No hay perfiles configurados"
        log_info "Ejecuta 'github-switch-user setup' para configurar"
    fi
}

# Función para configurar perfiles
setup_profiles() {
    log_info "Configuración de perfiles de GitHub"
    echo ""
    
    # Personal
    log_info "Perfil PERSONAL:"
    read -p "  Nombre: " personal_name
    read -p "  Email:  " personal_email
    read -p "  Token (opcional): " personal_token
    echo ""
    
    # Empresa
    log_info "Perfil EMPRESA:"
    read -p "  Nombre: " company_name
    read -p "  Email:  " company_email
    read -p "  Token (opcional): " company_token
    echo ""
    
    # Guardar configuración
    cat > "$CONFIG_FILE" <<EOF
# Perfil Personal
PERSONAL_NAME="$personal_name"
PERSONAL_EMAIL="$personal_email"
PERSONAL_TOKEN="$personal_token"

# Perfil Empresa
COMPANY_NAME="$company_name"
COMPANY_EMAIL="$company_email"
COMPANY_TOKEN="$company_token"
EOF
    
    chmod 600 "$CONFIG_FILE"
    log_success "Perfiles configurados correctamente"
}

# Main
case "$1" in
    personal)
        configure_personal
        ;;
    company)
        configure_company
        ;;
    current)
        show_current_user
        ;;
    list)
        list_profiles
        ;;
    setup)
        setup_profiles
        ;;
    *)
        echo "Uso: github-switch-user {personal|company|current|list|setup}"
        exit 1
        ;;
esac
SCRIPT

# Dar permisos de ejecución
chmod +x ~/.local/bin/github-switch-user

# Verificar que está en el PATH
echo "Script instalado en: ~/.local/bin/github-switch-user"
```

---

## 8. Configurar Git (Básico)

```bash
# Configurar nombre y email (ajustar según necesidad)
git config --global user.name "Tu Nombre"
git config --global user.email "tu.email@ejemplo.com"

# Configurar editor por defecto
git config --global core.editor "nano"

# Usar credenciales cacheadas
git config --global credential.helper cache
```

---

## 9. Instalar Fuente Nerd Font (Para iconos)

```bash
# Descargar e instalar una Nerd Font (ejemplo: CascadiaCode)
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts

# Descargar CascadiaCode Nerd Font
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/CascadiaCode.zip

# Descomprimir
unzip CascadiaCode.zip
rm CascadiaCode.zip

# Actualizar cache de fuentes
fc-cache -fv

cd ~
```

**Nota:** Luego debes configurar tu terminal para usar esta fuente.

---

## 10. Aplicar Todos los Cambios

```bash
# Recargar configuración de Bash
source ~/.bashrc

# Verificar que todo funciona
echo "Verificando instalación..."
echo ""

# Verificar Oh-My-Posh
echo "Oh-My-Posh version:"
oh-my-posh --version

# Verificar Conda
echo ""
echo "Conda version:"
conda --version

# Verificar entorno activo
echo ""
echo "Entorno Conda activo:"
conda info --envs | grep "*"

# Verificar script GitHub
echo ""
echo "GitHub User Switcher:"
which github-switch-user
```

---

## Resultado Esperado

Al abrir una nueva terminal, deberías ver el prompt así:

```
🐍 azurecli  ♥Username  📁 ~  ➜
```

**Elementos visuales:**
- 🐍 **Python/Conda** (Sky/Azul): Entorno activo
- ♥ **Usuario** (Plum/Púrpura): Tu nombre de usuario
- 📁 **Path** (Blush/Rosa): Directorio actual
- ➜ **Git** (Salmon/Salmón): Info de repositorio si estás en uno

---

## Comandos de Verificación

```bash
# Ver contenido de .bashrc
cat ~/.bashrc

# Ver aliases
cat ~/.bash_aliases

# Probar cambio de usuario GitHub
github-switch-user current

# Listar temas Oh-My-Posh disponibles
ls -la /usr/local/share/omp-templates/

# Ver entornos Conda
conda env list
```

---

## Troubleshooting

### Si Oh-My-Posh no muestra iconos:
1. Instala una Nerd Font (ver paso 9)
2. Configura tu terminal para usar la fuente instalada
3. Verifica que tu terminal soporte Unicode

### Si Conda no se activa automáticamente:
```bash
# Re-inicializar Conda
conda init bash
source ~/.bashrc
```

### Si el PATH no incluye .local/bin:
```bash
# Verificar
echo $PATH | grep .local/bin

# Si no aparece, agregar manualmente
export PATH="$HOME/.local/bin:$PATH"
```

### Si los colores no se ven:
```bash
# Verificar soporte de colores
echo $TERM

# Debería ser: xterm-256color o similar
# Si no, agregar a .bashrc:
export TERM=xterm-256color
```

---

## Entornos Conda Adicionales (Opcionales)

Si quieres crear los mismos entornos que en el sistema original:

```bash
# Crear entornos adicionales
conda create -n aifoundry python=3.11 -y
conda create -n aiservice python=3.11 -y
conda create -n autogen python=3.11 -y
conda create -n azureai python=3.11 -y
conda create -n blueaccess python=3.11 -y
conda create -n qrcodes python=3.11 -y
```

---

## Notas Importantes

1. **Backup actual**: Si ya tienes configuraciones, haz backup de:
   - `~/.bashrc`
   - `~/.bash_aliases`
   - `~/.gitconfig`

2. **Usuario**: El prompt mostrará tu nombre de usuario del sistema

3. **Tema**: El tema está en `/usr/local/share/omp-templates/almeida.omp.json`

4. **GitHub Switcher**: Necesitas ejecutar `github-switch-user setup` la primera vez para configurar tus perfiles

5. **Terminal**: Para mejor experiencia, usa terminales modernos que soporten:
   - Unicode
   - Nerd Fonts
   - 256 colores
   - True color (opcional)

---

## Script de Instalación Automática

Para automatizar todo, puedes crear un script:

```bash
#!/bin/bash
# Copiar cada sección de comandos aquí en orden
# y ejecutar: bash install.sh
```

**¡Listo!** Tu nuevo Ubuntu debería verse exactamente igual al WSL original.
