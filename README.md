# dotfiles

Configuraciones compartidas entre sistemas operativos, administradas con [GNU Stow](https://www.gnu.org/software/stow/).

## Estructura

Cada carpeta de primer nivel es un "paquete" de Stow que imita la estructura de `$HOME`:

```
dotfiles/
  wezterm/
    .wezterm.lua
```

## Uso

Instalar un paquete (crea symlinks en `$HOME`):

```bash
cd dotfiles
stow wezterm
```

Quitar un paquete (elimina los symlinks):

```bash
stow -D wezterm
```

Reinstalar tras un cambio de estructura:

```bash
stow -R wezterm
```

## Agregar una nueva configuración

1. Crear una carpeta nueva con el nombre del programa (ej: `nvim/`, `zsh/`).
2. Dentro, replicar la ruta relativa a `$HOME` (ej: `nvim/.config/nvim/init.lua`).
3. Correr `stow <nombre>`.
