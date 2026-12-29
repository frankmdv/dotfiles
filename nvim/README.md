# Configuración de Neovim

Config minimalista con [lazy.nvim](https://github.com/folke/lazy.nvim) para Neovim 0.12+. Tema Nord transparente.

Lenguajes: Web (JS/TS/React/HTML/CSS), Python, Lua y C#.
Tecla líder: `<Space>`. Pulsa `<Space>` y espera para ver los atajos, o `<Space>?` para los del buffer.

- [Dependencias](#dependencias)
- [Estructura](#estructura)
- [Plugins](#plugins)
- [Lenguajes](#lenguajes)
- [Atajos](#atajos)
- [Comandos](#comandos)
- [Comportamiento automático](#comportamiento-automático)
- [Solución de problemas](#solución-de-problemas)

## Dependencias

| Dependencia | Para qué |
|---|---|
| Neovim 0.12+, `git` | Base y descarga de plugins |
| `gcc`, `make`, `tree-sitter-cli` | Compilar parsers y `telescope-fzf-native` |
| `curl`, `unzip` | Descargas de Mason y treesitter |
| `ripgrep` | Buscar texto y archivos con Telescope |
| `nodejs`, `npm` | Servidores web, depuración de JS/TS y preview de Markdown |
| `python3` | Herramientas de Python (`debugpy`) |
| SDK de .NET | C#: Roslyn, CSharpier y depuración |
| `lazygit` | `<leader>gg` |
| `wl-clipboard` | Portapapeles del sistema |
| Una [Nerd Font](https://www.nerdfonts.com) | Iconos |

El comando de instalación para Fedora está en el [README general](../README.md#instalación).

## Estructura

```
init.lua              Tecla líder y carga de módulos
lazy-lock.json        Versiones fijadas de los plugins
lua/config/
  options.lua         Opciones y diagnósticos
  keymaps.lua         Atajos generales
  autocmds.lua        Comportamiento automático
  lazy.lua            Instalación y ajustes de lazy.nvim
lua/plugins/          Un archivo por área
```

## Plugins

| Archivo | Plugin | Función |
|---|---|---|
| `ui.lua` | nord.nvim | Tema |
| | lualine.nvim | Barra de estado |
| | which-key.nvim | Ayuda de atajos |
| | mini.icons | Iconos |
| `editor.lua` | oil.nvim | Explorador de archivos editable |
| | telescope.nvim, telescope-fzf-native | Buscador |
| | mini.pairs | Cierre de pares |
| | mini.surround | Añadir, borrar y cambiar delimitadores |
| | mini.ai | Más objetos de texto |
| | nvim-ts-autotag | Cierra y renombra etiquetas HTML/JSX |
| `navigation.lua` | smart-splits.nvim, backend-kitty | Navegación entre ventanas y paneles de kitty |
| `treesitter.lua` | nvim-treesitter | Resaltado, indentación y plegado |
| | nvim-treesitter-context | Contexto fijo en la parte superior |
| `lsp.lua` | nvim-lspconfig | Servidores LSP |
| | mason.nvim, mason-lspconfig, mason-tool-installer | Instalan y activan las herramientas |
| | roslyn.nvim | C# |
| | lazydev.nvim | API de Neovim al editar Lua |
| `completion.lua` | blink.cmp, friendly-snippets | Autocompletado y snippets |
| `format.lua` | conform.nvim | Formateo |
| `git.lua` | gitsigns.nvim | Cambios, stage y blame |
| | diffview.nvim | Diffs e historial |
| | lazygit.nvim | LazyGit dentro del editor |
| `dap.lua` | nvim-dap, nvim-dap-ui, nvim-dap-virtual-text, nvim-dap-python | Depuración |
| `markdown.lua` | render-markdown.nvim | Renderizado en el editor |
| | markdown-preview.nvim | Preview en el navegador |

## Lenguajes

Mason instala estas herramientas al abrir el primer archivo.

| Lenguaje | LSP | Formato | Depuración |
|---|---|---|---|
| JS / TS / React | vtsls, eslint, tailwindcss, emmet (solo JSX/TSX) | prettierd | js-debug-adapter |
| HTML / CSS | html, cssls, tailwindcss, emmet | prettierd | |
| JSON | jsonls | prettierd | |
| YAML / Markdown | | prettierd | |
| Python | basedpyright, ruff | ruff | debugpy |
| C# | roslyn | csharpier | netcoredbg |
| Lua | lua_ls | stylua | |

Para añadir un lenguaje: su herramienta en `tools` (`lsp.lua`), el parser en `parsers` (`treesitter.lua`) y el formateador en `formatters_by_ft` (`format.lua`).

## Atajos

`<leader>` es `<Space>`. Modo normal salvo que se indique.

### General

| Atajo | Acción |
|---|---|
| `<C-s>` | Guardar (normal, inserción y visual) |
| `<leader>qq` | Salir de todo |
| `<Esc>` | Limpiar el resaltado de búsqueda |
| `<C-h/j/k/l>` | Moverse entre ventanas y paneles de kitty |
| `<C-flechas>` | Redimensionar la ventana |
| `<S-h>` / `<S-l>` | Buffer anterior / siguiente |
| `<leader>bd` / `<leader>bo` | Cerrar buffer / cerrar los demás |
| `<A-j>` / `<A-k>` | Mover línea o selección abajo / arriba |
| `<` / `>` (visual) | Indentar sin perder la selección |
| `p` (visual) | Pegar sin sobrescribir el registro |
| `<Esc><Esc>` (terminal) | Salir del modo terminal |
| `<leader>?` | Atajos del buffer |

### Archivos y búsqueda

| Atajo | Acción |
|---|---|
| `-` | Explorador en el directorio padre (`q` cierra) |
| `<leader><space>`, `<leader>ff` | Archivos |
| `<leader>fg` | Buscar texto en el proyecto |
| `<leader>fw` | Buscar la palabra bajo el cursor |
| `<leader>/` | Buscar en el buffer |
| `<leader>fb` / `<leader>fr` | Buffers / archivos recientes |
| `<leader>fs` / `<leader>fd` | Símbolos / diagnósticos |
| `<leader>fh` / `<leader>fk` | Ayuda / atajos |
| `<leader>fc` | Temas |
| `<leader>fn` | Archivos de esta configuración |
| `<leader>fR` | Retomar la última búsqueda |

En Telescope, `<C-j>` y `<C-k>` recorren los resultados.

### Código

| Atajo | Acción |
|---|---|
| `gd` / `gD` | Definición / declaración |
| `grr` | Referencias |
| `gI` | Implementaciones |
| `gy` | Definición de tipo |
| `<leader>cr` | Renombrar |
| `<leader>ca` | Acción de código (normal y visual) |
| `<leader>cf` | Formatear (normal y visual) |
| `<leader>cs` | Símbolos del documento |
| `<leader>cd` | Diagnóstico de la línea |
| `<leader>ch` | Alternar inlay hints |
| `<leader>cm` | Abrir Mason |
| `<C-k>` (inserción) | Firma de la función |

### Autocompletado (inserción)

| Atajo | Acción |
|---|---|
| `<Tab>` / `<S-Tab>` | Opción siguiente / anterior, o saltar en el snippet |
| `<CR>`, `<C-y>` | Aceptar |
| `<C-space>` | Abrir el menú |

### Git

| Atajo | Acción |
|---|---|
| `<leader>gg` | LazyGit |
| `]h` / `[h` | Hunk siguiente / anterior |
| `<leader>gs` / `<leader>gr` | Stage / reset del hunk o la selección |
| `<leader>gS` | Stage del archivo |
| `<leader>gu` | Deshacer stage |
| `<leader>gp` | Previsualizar hunk |
| `<leader>gb` / `<leader>gB` | Blame de la línea / alternar blame en línea |
| `<leader>gd` / `<leader>gq` | Abrir / cerrar el diff del repositorio |
| `<leader>gh` / `<leader>gH` | Historial del archivo / del repositorio |
| `ih` (operador y visual) | Objeto de texto: hunk |

### Depuración

| Atajo | Acción |
|---|---|
| `<leader>db` / `<leader>dB` | Breakpoint / breakpoint condicional |
| `<leader>dc` | Iniciar o continuar |
| `<leader>di` / `<leader>do` / `<leader>dO` | Step into / over / out |
| `<leader>dr` | REPL |
| `<leader>dl` | Repetir la última sesión |
| `<leader>dt` | Terminar |
| `<leader>du` | Alternar la interfaz |
| `<leader>de` | Evaluar expresión (normal y visual) |

### Markdown

| Atajo | Acción |
|---|---|
| `<leader>mr` | Alternar el renderizado |
| `<leader>mp` | Preview en el navegador |

## Comandos

No hay comandos propios. Estos, de Neovim y los plugins, son los más útiles para el mantenimiento:

| Comando | Función |
|---|---|
| `:Lazy` | Gestionar plugins |
| `:Lazy restore` | Volver a las versiones de `lazy-lock.json` |
| `:Mason` | Gestionar servidores y herramientas |
| `:MasonToolsInstall` | Instalar las herramientas que falten |
| `:TSUpdate` | Actualizar los parsers |
| `:ConformInfo` | Ver los formateadores del archivo |
| `:checkhealth` | Diagnosticar problemas |

## Comportamiento automático

- Formatea al guardar.
- Crea los directorios que falten al guardar.
- Vuelve a la última posición al abrir un archivo.
- Recarga los archivos modificados fuera de Neovim.
- Resalta el texto copiado.
- Activa ajuste de línea y corrector en Markdown, texto y commits.
- Usa 4 espacios en C# y Python, y 2 en el resto.
- Cierra con `q` las ventanas de ayuda, quickfix y similares.

## Solución de problemas

### Python deja de funcionar tras actualizar Fedora

Aparece `Client basedpyright quit with exit code 1` o no arranca la depuración. Ocurre cuando Fedora cambia de versión de Python (por ejemplo, de 3.14 a 3.15), porque `basedpyright` y `debugpy` quedan instalados para la anterior.

Abre `:Mason` y reinstálalos:

```vim
:MasonInstall --force basedpyright debugpy
```

Después, reinicia Neovim.
