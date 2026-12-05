<div align="center">

<img src="docs/media/perseo-nuevo.png" width="100" alt="Perseo, el pug que da vida al proyecto">

# PerseOS TV

**Minimalista por diseño. Retro de corazón.**

Un launcher independiente para Android TV, creado en Chile e inspirado en la era de los 16 bits.

[Documentación](wiki/Home.md) · [Instalación](wiki/Instalacion.md) · [Compatibilidad](wiki/Compatibilidad.md) · [Cambios](CHANGELOG.md)

`Android TV` · `Java nativo` · `API 26+` · `1.4.1-rc1`

</div>

![Arte de fondo de PerseOS TV](docs/media/araucania-banner.jpg)

## Configura tu PerseOS

**Nuevo: PerseOS Setup 2.0 experimental.** Elige multimedia, consola retro o gaming; selecciona mandos Xbox, PlayStation, Nintendo, teclado y mouse USB/Bluetooth y aplicaciones opcionales.

[Configurador web](https://kaaaweee-hub.github.io/perseos-tv-home/#setup) (requiere Pages habilitado) · [Asistente local y requisitos](setup/README.md) · [Código del sitio](docs/index.html)

Primero se comprueba conectividad. El asistente local realiza las descargas verificables sin instalar servicios residentes. La selección web es una referencia JSON, no una instalación directa. Moonlight tiene una ruta automática experimental; otras aplicaciones requieren tienda oficial.

## Tu televisor, sin ruido

Siete favoritos, una biblioteca de aplicaciones y un reloj con clima local. Una interfaz pensada para el mando, sin recomendaciones promocionales del propio launcher.

| Experiencia | Diseño |
|---|---|
| Inicio | Dock compacto de siete favoritos |
| Navegación | D-Pad, menú lateral y biblioteca |
| Personalización | Fondos intercambiables y mascota Perseo |
| Clima | Siete ciudades chilenas, sin GPS, mediante Open-Meteo |
| Recuperación | Restauración del HOME anterior registrado |

## Elige tu versión

| Versión | Estado |
|---|---|
| [1.3.0](releases/PerseOS-TV-Home-v1.3.0.zip) | Fuente archivada; probada en TCL BeyondTV, Android 9 |
| 1.4.0-rc1 | Candidata universal anterior |
| 1.4.1-rc1 | Candidata con selector ampliable de fondos; pruebas pendientes |

Android TV API 26+ es el objetivo, no una certificación de compatibilidad. Google TV, Xiaomi, Caixun y Sony requieren pruebas. VIDAA, Tizen, webOS y Roku no son compatibles.

## Comenzar

En macOS, activa y autoriza ADB en la TV, conecta ambos equipos a una red de confianza y consulta la [guía de instalación](wiki/Instalacion.md). Desde la raíz del proyecto:

```bash
chmod +x instalar.command restaurar.command
./instalar.command
```

El instalador utiliza Homebrew, JDK 17 y Android SDK. En dispositivos con emparejamiento inalámbrico, configura primero `adb pair` y `adb connect`. Una actualización sobre PerseOS existente reemplaza el APK incluso si no se cambia HOME. Conserva la firma local y registra el launcher anterior. No modifica firmware ni aplica debloat.

## Explorar

| Recurso | Contenido |
|---|---|
| [Sitio estático](docs/index.html) | Landing del proyecto (Pages pendiente) |
| [Wiki](wiki/Home.md) | Uso, arquitectura y pruebas |
| [Recuperación](wiki/Recuperacion.md) | Regreso al HOME anterior |
| [Colección Retro](wallpapers/README.md) | Catálogo previsto de mundos 16-bit |

## Créditos y distribución

Proyecto independiente. Clima: [Open-Meteo](https://open-meteo.com/). La licencia pública y los derechos de redistribución de recursos de terceros están pendientes de revisión. No se concede todavía una licencia de código abierto. Nunca publiques claves de firma, respaldos ni datos de dispositivos.


## PerseOS Setup 2.0 (experimental)

[Asistente modular de instalación](setup/README.md) · [Catálogo de componentes](setup/catalog.json).

Desde un checkout actualizado, con Python 3 y ADB instalados, ejecuta `python3 setup/setup.py`. El asistente local comprueba conectividad, permite elegir periféricos y módulos y registra el progreso. La instalación automática se limita a APK verificables; las demás aplicaciones se derivan a sus tiendas oficiales. No sustituye ni actualiza el launcher existente. Pendiente de pruebas físicas.

## Colección de mundos · 1.4.1-rc1

[Catálogo y guía de fondos](wallpapers/README.md). El launcher conserva sus tres fondos integrados y admite fondos locales, vista previa, eliminación y descarga HTTPS verificada desde el catálogo público cuando esté disponible. Para un repositorio privado se utiliza sincronización ADB desde el computador autorizado. Las imágenes adicionales se publican mediante el paquete local y no se incluyen en el APK. Pendiente de compilación y prueba física.
