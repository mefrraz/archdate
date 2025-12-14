# ArchDate 📅
ArchDate is a robust, portable maintenance tool for Arch Linux and derivatives (Manjaro, EndeavourOS). It automates updates, cleaning, security checks, and optimization tasks using `pacman` and `yay`.

**Language / Idioma**: [English](#english-instructions) | [Português](#instruções-em-português)

---

## English Instructions

### Features
- **Portable**: Run it from anywhere.
- **Configurable**: Choose how you want logs (`file`, `stdout`, `none`) and recommendations.
- **Smart Recommendations**: Suggests fixes for lock files and other issues.
- **Comprehensive**: Handles System Updates (Pacman+AUR), Cleaning, Security, Optimization, and **Flatpak** management.
- **Modes**: Standard, Zen (Menu), and Pro (Recipe-based).

### Installation
1.  Download or clone the repository.
2.  Run the installer:
    ```bash
    ./install_archdate.sh
    ```
3.  The command `archdate` will be available globally.

### Usage
- **Standard Routine**: Run automatic maintenance.
    ```bash
    archdate
    ```
- **Zen Mode**: Interactive menu.
    ```bash
    archdate zen
    ```
- **Pro Mode**: Use `archdate.pro` recipe file for fine-grained control.
    ```bash
    archdate pro
    ```
- **Uninstall**: Remove ArchDate from your system.
    ```bash
    archdate uninstall
    ```

### Configuration
Edit `archdate/archdate.conf` to change log settings, themes (default: cyan), and language.

---

## Instruções em Português

### Funcionalidades
- **Portátil**: Executa a partir de qualquer pasta.
- **Configurável**: Controla os logs e recomendações.
- **Manutenção Arch**: Utiliza `pacman` e `yay` para gestão de pacotes e limpeza.
- **Suporte Flatpak**: Atualiza e limpa aplicações Flatpak.
- **Modos**: Standard, Zen (Menu) e Pro (Receita).

### Instalação
1.  Descarrega o repositório.
2.  Executa o instalador:
    ```bash
    ./install_archdate.sh
    ```
3.  O comando `archdate` ficará disponível no terminal.

### Utilização
- **Rotina Padrão**: Executa manutenção automática.
    ```bash
    archdate
    ```
- **Modo Zen**: Menu interativo.
    ```bash
    archdate zen
    ```
- **Modo Pro**: Usa o ficheiro `archdate.pro` para controlo avançado.
    ```bash
    archdate pro
    ```
- **Desinstalar**: Remove o ArchDate do sistema.
    ```bash
    archdate uninstall
    ```

### Configuração
Edita o ficheiro `archdate/archdate.conf` para alterar logs, tema (padrão: ciano) e idioma.
