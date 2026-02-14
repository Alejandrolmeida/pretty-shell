#!/bin/bash

################################################################################
# Setup Ubuntu - Configuración Completa de Shell
# Script para replicar la configuración de Bash del usuario almeida
################################################################################

set -e  # Exit on error

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# Funciones de logging
log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[✓]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[⚠]${NC} $1"; }
log_error() { echo -e "${RED}[✗]${NC} $1"; }
log_step() { echo -e "\n${MAGENTA}[STEP]${NC} ${CYAN}$1${NC}\n"; }

# Función para confirmar acciones
confirm() {
    read -p "$(echo -e ${YELLOW}$1${NC} [y/N]: )" -n 1 -r
    echo
    [[ $REPLY =~ ^[Yy]$ ]]
}

################################################################################
# PASO 1: Actualizar sistema e instalar dependencias
################################################################################
log_step "1/10 - Actualizando sistema e instalando dependencias básicas"

if confirm "¿Actualizar sistema e instalar dependencias (curl, wget, git, build-essential)?"; then
    log_info "Actualizando sistema..."
    sudo apt update && sudo apt upgrade -y
    
    log_info "Instalando dependencias..."
    sudo apt install -y curl wget git build-essential unzip
    
    log_success "Sistema actualizado y dependencias instaladas"
else
    log_warning "Saltando actualización del sistema"
fi

################################################################################
# PASO 2: Instalar Oh-My-Posh
################################################################################
log_step "2/10 - Instalando Oh-My-Posh"

if command -v oh-my-posh &> /dev/null; then
    log_warning "Oh-My-Posh ya está instalado ($(oh-my-posh --version))"
else
    log_info "Descargando e instalando Oh-My-Posh..."
    curl -s https://ohmyposh.dev/install.sh | bash -s
    
    # Agregar al PATH temporalmente
    export PATH="$PATH:/usr/local/bin"
    
    if command -v oh-my-posh &> /dev/null; then
        log_success "Oh-My-Posh instalado correctamente"
    else
        log_error "Error al instalar Oh-My-Posh"
        exit 1
    fi
fi

################################################################################
# PASO 3: Crear tema personalizado Oh-My-Posh
################################################################################
log_step "3/10 - Creando tema personalizado Oh-My-Posh"

sudo mkdir -p /usr/local/share/omp-templates

log_info "Creando tema almeida.omp.json..."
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

log_success "Tema personalizado creado en /usr/local/share/omp-templates/almeida.omp.json"

################################################################################
# PASO 4: Instalar Miniconda3
################################################################################
log_step "4/10 - Instalando Miniconda3"

if [ -d "$HOME/miniconda3" ]; then
    log_warning "Miniconda3 ya está instalado en $HOME/miniconda3"
else
    if confirm "¿Instalar Miniconda3?"; then
        log_info "Descargando Miniconda3..."
        cd ~
        wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh
        
        log_info "Instalando Miniconda3..."
        bash miniconda.sh -b -p $HOME/miniconda3
        
        log_info "Inicializando Conda..."
        $HOME/miniconda3/bin/conda init bash
        
        # Activar conda en la sesión actual
        eval "$($HOME/miniconda3/bin/conda shell.bash hook)"
        
        rm miniconda.sh
        log_success "Miniconda3 instalado correctamente"
    else
        log_warning "Saltando instalación de Miniconda3"
    fi
fi

################################################################################
# PASO 5: Crear entorno Conda 'azurecli'
################################################################################
log_step "5/10 - Creando entorno Conda 'azurecli'"

# Asegurar que conda esté disponible
if [ -f "$HOME/miniconda3/bin/conda" ]; then
    eval "$($HOME/miniconda3/bin/conda shell.bash hook)"
    
    # Verificar si el entorno ya existe
    if conda env list | grep -q "^azurecli "; then
        log_warning "El entorno 'azurecli' ya existe"
    else
        log_info "Creando entorno azurecli con Python 3.11..."
        conda create -n azurecli python=3.11 -y
        log_success "Entorno 'azurecli' creado"
    fi
    
    if confirm "¿Instalar Azure CLI en el entorno?"; then
        log_info "Instalando Azure CLI..."
        conda activate azurecli
        pip install azure-cli
        log_success "Azure CLI instalado"
    fi
else
    log_warning "Conda no está instalado, saltando creación de entorno"
fi

################################################################################
# PASO 6: Hacer backup de .bashrc actual
################################################################################
log_step "6/10 - Backup de configuración actual"

if [ -f "$HOME/.bashrc" ]; then
    BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
    log_info "Creando backup de .bashrc en $BACKUP_FILE"
    cp "$HOME/.bashrc" "$BACKUP_FILE"
    log_success "Backup creado"
fi

################################################################################
# PASO 7: Configurar .bashrc
################################################################################
log_step "7/10 - Configurando .bashrc"

log_info "Agregando configuración personalizada a .bashrc..."

# Verificar si ya existe la configuración
if grep -q "# Oh-My-Posh - Prompt Personalizado" "$HOME/.bashrc" 2>/dev/null; then
    log_warning "La configuración personalizada ya existe en .bashrc"
else
    cat >> ~/.bashrc <<'EOF'

# ========================================
# Configuración Personalizada - Almeida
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
    log_success "Configuración agregada a .bashrc"
fi

################################################################################
# PASO 8: Configurar .bash_aliases
################################################################################
log_step "8/10 - Configurando .bash_aliases"

log_info "Creando archivo .bash_aliases..."
cat > ~/.bash_aliases <<'EOF'
# GitHub User Switcher aliases
alias ghp='github-switch-user personal'
alias ghc='github-switch-user company'
alias ghw='github-switch-user current'
alias ghls='github-switch-user list'
alias ghsetup='github-switch-user setup'
EOF

log_success "Archivo .bash_aliases creado"

################################################################################
# PASO 9: Instalar script GitHub User Switcher
################################################################################
log_step "9/10 - Instalando GitHub User Switcher"

mkdir -p ~/.local/bin

log_info "Creando script github-switch-user..."
cat > ~/.local/bin/github-switch-user <<'GHSCRIPT'
#!/bin/bash

# GitHub User Switcher Script
# Script para cambiar rápidamente entre usuarios de GitHub

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

CONFIG_DIR="$HOME/.github-profiles"
CONFIG_FILE="$CONFIG_DIR/profiles.conf"

mkdir -p "$CONFIG_DIR"

show_current_user() {
    log_info "Configuración actual de Git:"
    echo -e "  ${CYAN}Nombre:${NC}  $(git config --global user.name || echo 'No configurado')"
    echo -e "  ${CYAN}Email:${NC}   $(git config --global user.email || echo 'No configurado')"
    echo -e "  ${CYAN}Token:${NC}   $(if [[ -n "$(git config --global github.token)" ]]; then echo '***configurado***'; else echo 'No configurado'; fi)"
}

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

setup_profiles() {
    log_info "Configuración de perfiles de GitHub"
    echo ""
    
    log_info "Perfil PERSONAL:"
    read -p "  Nombre: " personal_name
    read -p "  Email:  " personal_email
    read -p "  Token (opcional): " personal_token
    echo ""
    
    log_info "Perfil EMPRESA:"
    read -p "  Nombre: " company_name
    read -p "  Email:  " company_email
    read -p "  Token (opcional): " company_token
    echo ""
    
    cat > "$CONFIG_FILE" <<EOFCONF
# Perfil Personal
PERSONAL_NAME="$personal_name"
PERSONAL_EMAIL="$personal_email"
PERSONAL_TOKEN="$personal_token"

# Perfil Empresa
COMPANY_NAME="$company_name"
COMPANY_EMAIL="$company_email"
COMPANY_TOKEN="$company_token"
EOFCONF
    
    chmod 600 "$CONFIG_FILE"
    log_success "Perfiles configurados correctamente en $CONFIG_FILE"
}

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
        echo ""
        echo "Comandos:"
        echo "  personal - Cambiar a perfil personal"
        echo "  company  - Cambiar a perfil empresa"
        echo "  current  - Ver configuración actual"
        echo "  list     - Listar perfiles configurados"
        echo "  setup    - Configurar perfiles"
        exit 1
        ;;
esac
GHSCRIPT

chmod +x ~/.local/bin/github-switch-user
log_success "Script github-switch-user instalado en ~/.local/bin/"

################################################################################
# PASO 10: Instalar Nerd Font (opcional)
################################################################################
log_step "10/10 - Instalando Nerd Font para iconos"

if confirm "¿Instalar CascadiaCode Nerd Font para iconos?"; then
    log_info "Descargando CascadiaCode Nerd Font..."
    mkdir -p ~/.local/share/fonts
    cd ~/.local/share/fonts
    
    wget -q https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/CascadiaCode.zip
    
    log_info "Instalando fuente..."
    unzip -q CascadiaCode.zip
    rm CascadiaCode.zip
    
    log_info "Actualizando cache de fuentes..."
    fc-cache -fv > /dev/null 2>&1
    
    cd ~
    log_success "CascadiaCode Nerd Font instalada"
    log_warning "No olvides configurar tu terminal para usar 'CaskaydiaCove Nerd Font'"
else
    log_warning "Saltando instalación de Nerd Font"
    log_info "Los iconos pueden no verse correctamente sin una Nerd Font"
fi

################################################################################
# FINALIZACIÓN
################################################################################
echo ""
log_step "✨ Instalación completada ✨"
echo ""

log_info "Resumen de instalación:"
echo "  ✓ Oh-My-Posh instalado"
echo "  ✓ Tema personalizado configurado"
echo "  ✓ Miniconda3 instalado"
echo "  ✓ Entorno azurecli creado"
echo "  ✓ .bashrc configurado"
echo "  ✓ GitHub User Switcher instalado"
echo ""

log_warning "IMPORTANTE: Para aplicar los cambios, ejecuta:"
echo -e "  ${CYAN}source ~/.bashrc${NC}"
echo ""
log_info "O cierra y abre una nueva terminal"
echo ""

log_info "Comandos útiles:"
echo "  • gh-switch-user setup  - Configurar perfiles de Git"
echo "  • ghw                   - Ver configuración Git actual"
echo "  • conda env list        - Ver entornos Conda"
echo ""

if confirm "¿Recargar .bashrc ahora?"; then
    log_info "Recargando configuración..."
    echo ""
    exec bash
else
    log_info "Recuerda ejecutar: source ~/.bashrc"
fi
