# archlinux-pkgbuilds

Colección de recetas `PKGBUILD` personalizadas para instalar y gestionar paquetes locales o precompilados en **Arch Linux** mediante `makepkg` y `pacman`.

## Paquetes incluidos

| Carpeta | Paquete (`pkgname`) | Versión | Descripción |
| :--- | :--- | :--- | :--- |
| [`antigravity/`](./antigravity) | `antigravity` | `2.39.0-1` | Antigravity — Agentic Desktop Application de Google |

## Uso general

1. Ingresa a la carpeta del paquete que deseas compilar:
   ```bash
   cd antigravity
   ```
2. Si el paquete utiliza un archivo fuente local (por ejemplo `Antigravity.tar.gz`), colócalo o crea un enlace simbólico dentro de esa carpeta.
3. Compila e instala con `makepkg`:
   ```bash
   makepkg -si
   ```

## Notas

- Los archivos fuente pesados (`*.tar.gz`, `*.zip`, `*.deb`) y los paquetes compilados (`*.pkg.tar.zst`) están excluidos en `.gitignore`.
- Cada subcarpeta contiene su propio `PKGBUILD`, `.SRCINFO` y archivos auxiliares listos para `makepkg`.
