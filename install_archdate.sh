#!/usr/bin/env bash
set -eo pipefail

# --- CONFIGURAÇÃO VISUAL ---
ESC_SEQ="\x1b["
RESET=$ESC_SEQ"39;49;00m"
BOLD=$ESC_SEQ"01m"
C_BLUE=$ESC_SEQ"1;34m"
C_GREY=$ESC_SEQ"0;37m"
C_GREEN=$ESC_SEQ"1;32m"
C_RED=$ESC_SEQ"1;31m"

# Diretório de destino (Local folder relative to this script)
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
DEST_DIR="$SCRIPT_DIR/archdate"

# --- FUNÇÕES VISUAIS ---
print_header() {
    # clear 2>/dev/null || true (Disabled by user request)
    echo -e "${C_BLUE}"
    # Horizontal Combined ASCII Art
    cat << "EOF"
                _         _       _            _           _        _ _ 
  __ _ _ __ ___| |__   __| | __ _| |_ ___     (_)_ __  ___| |_ __ _| | |
 / _` | '__/ __| '_ \ / _` |/ _` | __/ _ \    | | '_ \/ __| __/ _` | | |
| (_| | | | (__| | | | (_| | (_| | ||  __/    | | | | \__ \ || (_| | | |
 \__,_|_|  \___|_| |_|\__,_|\__,_|\__\___|    |_|_| |_|___/\__\__,_|_|_|
                                                                        
EOF
    echo -e "${RESET}"
}

show_status() {
    local message="$1"
    local status="$2" # OK or FAIL
    local padding=60
    local len=${#message}
    local gap=$((padding - len))
    local spaces=""
    if [ $gap -gt 0 ]; then spaces=$(printf "%*s" $gap ""); fi
    
    if [ "$status" == "OK" ]; then
        # Changed OK color to Blue as requested
        echo -e "${C_BLUE}[+] ${C_GREY}${message}${spaces}${C_BLUE}[OK]${RESET}"
    else
        echo -e "${C_BLUE}[!] ${C_GREY}${message}${spaces}${C_BLUE}[FAILED]${RESET}"
    fi
}

# --- INICIO ---
print_header

# 1. SELEÇÃO DE IDIOMA (Default to English)
SELECTED_LANG="en"

echo ""
echo -e "${C_BLUE}--- STARTING INSTALLATION ---${RESET}"

# 2. PREPARAR DIRETÓRIOS
# Refresh sudo credentials to prevent setup.sh from failing due to hidden prompt
if sudo -v; then
    # Keep sudo alive
    while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &
else
    echo -e "${C_RED}Error: Sudo access required for installation.${RESET}"
    exit 1
fi

show_status "Creating directory structure..." "OK"
mkdir -p "$DEST_DIR"
mkdir -p "$DEST_DIR/logs"
mkdir -p "$DEST_DIR/backups"
mkdir -p "$DEST_DIR/bin"
mkdir -p "$DEST_DIR/lang"

# 3. COPIAR FICHEIROS
# Resolve absolute path of current script directory
# SCRIPT_DIR defined at top
SOURCES_DIR="$SCRIPT_DIR/sources"

if [ ! -d "$SOURCES_DIR" ]; then
    show_status "Start installation..." "FAIL"
    echo "Error: 'sources' directory not found at $SOURCES_DIR"
    exit 1
fi

# Copy main scripts from sources/
cp "$SOURCES_DIR/everyday.sh" "$DEST_DIR/"
cp "$SOURCES_DIR/archdate.conf" "$DEST_DIR/"
cp "$SOURCES_DIR/setup.sh" "$DEST_DIR/"
cp "$SCRIPT_DIR/uninstall_archdate.sh" "$DEST_DIR/uninstall.sh"
chmod +x "$DEST_DIR/everyday.sh"
chmod +x "$DEST_DIR/setup.sh"
chmod +x "$DEST_DIR/uninstall.sh"
show_status "Copying core scripts..." "OK"

# Copy language files
cp -r "$SOURCES_DIR/lang/"* "$DEST_DIR/lang/"
show_status "Copying language packs..." "OK"

# Copy glossary
if ls "$SOURCES_DIR"/GLOSSARY_*.md 1> /dev/null 2>&1; then
    cp "$SOURCES_DIR"/GLOSSARY_*.md "$DEST_DIR/"
    show_status "Copying documentation..." "OK"
fi

# 4. CONFIGURAR IDIOMA
# Use sed to replace the language in the installed conf
sed -i "s/^LANGUAGE=.*/LANGUAGE=\"$SELECTED_LANG\"/" "$DEST_DIR/archdate.conf"
show_status "Configuring language ($SELECTED_LANG)..." "OK"

# 5. INSTALAR COMANDO GLOBAL
echo ""
echo -e "${C_BLUE}--- REGISTERING COMMAND ---${RESET}"
# Run setup.sh inside the destination to register the command
if output=$("$DEST_DIR/setup.sh" install 2>&1); then
    show_status "Linking 'archdate' to /usr/local/bin..." "OK"
else
    show_status "Linking 'archdate' to /usr/local/bin..." "FAIL"
    echo -e "${C_BLUE}Error running setup.sh:${RESET}"
    echo "$output"
    exit 1
fi

echo ""
echo -e "${C_BLUE}${BOLD}INSTALLATION COMPLETE / INSTALAÇÃO CONCLUÍDA!${RESET}"
echo ""
echo -e "Run ${BOLD}archdate${RESET} to start."
echo -e "Execute ${BOLD}archdate zen${RESET} for interactive mode."
echo ""