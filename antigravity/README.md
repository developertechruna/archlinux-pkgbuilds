# antigravity (Arch Linux PKGBUILD)

Receta `PKGBUILD` para empaquetar e instalar **Google Antigravity** (`Antigravity.tar.gz`, arquitectura `x86_64`) en Arch Linux.

## Características del paquete

- Instala la aplicación en `/opt/antigravity` con permisos SUID (`4755`) en `chrome-sandbox`.
- Expone el lanzador `/usr/bin/antigravity` con soporte para banderas personalizadas en `~/.config/antigravity-flags.conf`.
- Extrae automáticamente el ícono `512x512` desde `resources/app.asar` hacia `/usr/share/icons/hicolor/512x512/apps/antigravity.png` y `/usr/share/pixmaps/antigravity.png`.
- Registra `antigravity.desktop` y el esquema URL `x-scheme-handler/antigravity` (`antigravity://`).
- Coexiste sin conflictos con `antigravity-ide`.

## Compilación e instalación

1. Coloca o enlaza tu archivo `Antigravity.tar.gz` dentro de este directorio:
   ```bash
   ln -s /ruta/a/Antigravity.tar.gz ./Antigravity.tar.gz
   ```
2. Compila e instala el paquete:
   ```bash
   makepkg -si
   ```
   *(Si únicamente deseas generar el `.pkg.tar.zst` y limpiar directorios temporales, ejecuta `makepkg -fc` y luego `sudo pacman -U antigravity-*.pkg.tar.zst`).*

## Actualizar a una nueva versión

Cuando descargues una versión nueva de `Antigravity.tar.gz`:

1. Actualiza `pkgver` en `PKGBUILD`.
2. Calcula el nuevo hash SHA-256 (`sha256sum Antigravity.tar.gz`) y reemplaza el primer valor de `sha256sums` en `PKGBUILD`.
3. Regenera `.SRCINFO`:
   ```bash
   makepkg --printsrcinfo > .SRCINFO
   ```
4. Ejecuta `makepkg -si`.
