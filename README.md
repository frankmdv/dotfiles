# dotfiles

Configuración personal para Linux (Fedora). Cada herramienta vive en este repositorio y se enlaza desde su ubicación habitual.

| Carpeta | Herramienta | Se enlaza en | Estado |
|---|---|---|---|
| [`nvim/`](nvim/README.md) | Neovim | `~/.config/nvim` | En uso |
| `kitty/` | Terminal kitty | `~/.config/kitty` | En uso |
| `.zshrc` | zsh | `~/.zshrc` | En uso |
| `qtile/`, `picom/`, `rofi/` | Escritorio X11 | `~/.config/<nombre>` | Sin enlazar actualmente |

## Instalación

### 1. Dependencias

```sh
sudo dnf install neovim kitty zsh git gcc make curl unzip \
  ripgrep fd-find tree-sitter-cli nodejs nodejs-npm python3 lazygit wl-clipboard \
  fzf zoxide
```

- **C#:** instala además el SDK de .NET, por ejemplo `dotnet-sdk-10.0`.
- **X11:** usa `xclip` en lugar de `wl-clipboard`.
- **Fuente:** [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads), en `~/.fonts`. Sin ella no se ven los iconos.
- **[Oh My Zsh](https://ohmyz.sh):** `.zshrc` lo carga desde `~/.oh-my-zsh`. Clónalo así para no tocar `.zshrc`:

```sh
git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Para qué sirve cada dependencia de Neovim: [`nvim/README.md`](nvim/README.md#dependencias).

### 2. Clonar y enlazar

Si ya tienes alguna de estas configuraciones, muévela antes a otro sitio: `ln` no sobrescribe archivos, y si el destino es una carpeta crea el enlace dentro de ella.

```sh
git clone https://github.com/frankmdv/dotfiles.git ~/dotfiles
cd ~/dotfiles
mkdir -p ~/.config

ln -s "$PWD/nvim"   ~/.config/nvim
ln -s "$PWD/kitty"  ~/.config/kitty
ln -s "$PWD/.zshrc" ~/.zshrc
```

### 3. Primer arranque

- **zsh:** `chsh -s "$(command -v zsh)"` lo deja como shell por defecto. Al abrirlo se descargan Znap y sus plugins.
- **Neovim:** al abrirlo se instalan los plugins. Los servidores LSP se instalan al abrir el primer archivo.

## kitty

- `kitty.conf`: punto de entrada, incluye `appearance.conf`.
- `appearance.conf`: tema Nord, opacidad 0.91 y FiraCode Nerd Font a 13 pt.
- `navigation.conf`: paneles y navegación compartida con Neovim.
- `navigate.py`: cambia de panel o, si no hay vecino, envía la tecla al programa.
- `themes/`: temas disponibles. Para cambiar, edita la línea `include` de `appearance.conf` y recarga con `Ctrl+Shift+F5`.

| Atajo | Acción |
|---|---|
| `Ctrl+Shift+Enter` | Nuevo panel en el mismo directorio |
| `Ctrl+H/J/K/L` | Moverse entre paneles de kitty y ventanas de Neovim |
| `Ctrl+Shift+L` | Ampliar el panel actual / volver a ver todos |

Si no hay panel a la derecha, `Ctrl+L` limpia la pantalla como siempre.

La integración usa el control remoto de kitty, limitado a un socket en `$XDG_RUNTIME_DIR`. Los cambios en esa opción requieren cerrar y abrir kitty.

## zsh

| Componente | Función |
|---|---|
| [Znap](https://github.com/marlonrichert/zsh-snap) | Gestor de plugins; se descarga solo en `~/.config/zsh/znap` |
| zsh-autocomplete | Autocompletado mientras escribes |
| zsh-syntax-highlighting | Resaltado de comandos |
| Oh My Zsh | Tema `agnoster` y plugin `git` (alias como `gst` o `gp`) |
| [fzf](https://github.com/junegunn/fzf) | Búsqueda difusa |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Saltar a directorios frecuentes |

| Atajo | Acción |
|---|---|
| `Ctrl+R` | Buscar en el historial |
| `Ctrl+T` | Insertar la ruta de un archivo |
| `Alt+C` | Entrar en un subdirectorio |
| `z <nombre>` | Saltar a un directorio ya visitado |
| `zi` | Elegir de la lista de directorios visitados |

También añade `~/.local/bin` al `PATH` y define `nvim` como `EDITOR`. `~/.config/zsh` solo contiene descargas de Znap, por eso no se versiona.
