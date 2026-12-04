# PerseOS TV Home

![Perseo](docs/media/perseo.png)

**Tu televisor, sin ruido.** Launcher nativo para Android TV con siete favoritos, fondos de pantalla, clima y navegación D-Pad. Diseñado para equipos con recursos limitados.

[Landing local](docs/index.html) · [Wiki](wiki/Home.md) · [Cambios](CHANGELOG.md)

## Estado

- **1.3.0 estable:** aceptada visualmente por el usuario en TCL BeyondTV (Android 9, 1920×1080, 2 GB RAM).
- **1.4.0-rc1:** candidato universal, pendiente de compilación y pruebas físicas. No sustituye la versión estable.
- Android TV API 26+ como objetivo; Google TV, Xiaomi, Caixun y Sony requieren pruebas. VIDAA, Tizen, webOS y Roku no son compatibles.

## Instalar desde macOS

Con Android TV encendido, depuración ADB autorizada y Mac en la misma red, ejecuta `./instalar.command`. El instalador detecta fabricante, modelo y API; permite elegir el serial o IP:puerto. Para Android con emparejamiento inalámbrico, usa previamente `adb pair IP:PUERTO` y `adb connect IP:PUERTO`.

Requiere Homebrew, ADB, JDK 17 y Android SDK (API 28, build-tools 34); instala dependencias faltantes con consentimiento de las licencias. Conserva la firma local existente en `~/.perseos-tv-home/signing.jks`. No cambia firmware ni aplica debloat. En una actualización sobre PerseOS ya predeterminado, el APK nuevo reemplaza al anterior aunque se rechace la pregunta de Inicio.

## Uso

D-Pad para navegar; pulsación larga sobre un favorito para cambiarlo; botón Perseo o Atrás para abrir menú. El menú incluye apps, ajustes, fondos y ciudad del clima. Open-Meteo consulta coordenadas de la ciudad elegida cada 30 minutos durante uso activo; requiere internet. Entradas HDMI dependen del firmware.

## Recuperación

`./restaurar.command` selecciona el dispositivo y recupera el componente HOME guardado, sin desinstalar PerseOS. Si ya estaba instalado, introduce el HOME anterior conocido durante instalación; en TCL era `com.gathin.tvhome/.MainActivity`. No adivinar en otros dispositivos. Guarda APK previo y clave de firma cifrados fuera de GitHub. Android no garantiza downgrade conservando datos.

## Arquitectura

Java nativo, recursos Android, ADB, API Open-Meteo. `src/` launcher; `res/` mascota y tema; `assets/` fondos; `docs/` sitio estático; `wiki/` documentación; `releases/` ZIP estable. Optimizer y Studio independientes no se incluyen como módulos universales: no se ejecutan listas de debloat genéricas.

## Distribución

Repositorio privado recomendado. No se ha asignado licencia pública ni verificado derechos de redistribución de marcas/fondos; revisar antes de abrirlo. Open-Meteo: https://open-meteo.com/ . No subir claves ni respaldos de dispositivos.
