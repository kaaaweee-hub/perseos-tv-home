<div align="center">

<img src="docs/media/perseo.png" width="100" alt="Perseo, the pug mascot">

# PerseOS TV

**Minimal by design. Retro by heart.**

Un launcher independiente para Android TV, inspirado en la era de los 16 bits.

[Documentación](wiki/Home.md) · [Instalación](wiki/Instalacion.md) · [Compatibilidad](wiki/Compatibilidad.md) · [Cambios](CHANGELOG.md)

`Android TV` · `Java nativo` · `API 26+` · `1.4.0-rc1`

</div>

![Arte de fondo de PerseOS TV](docs/media/hero.jpg)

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
| 1.4.0-rc1 | Candidata universal; compilación y pruebas físicas pendientes |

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
| [Retro Collection](wallpapers/README.md) | Catálogo previsto de mundos 16-bit |

## English

PerseOS TV is an independent native Android TV launcher with seven favorites, a compact weather widget, interchangeable wallpapers and remote-friendly navigation. Version 1.3.0 was tested on TCL BeyondTV; 1.4.0-rc1 is an unvalidated universal candidate. See the installation and recovery guides before updating. No firmware modification or generic debloat is performed.

## Créditos y distribución

Proyecto independiente. Clima: [Open-Meteo](https://open-meteo.com/). La licencia pública y los derechos de redistribución de recursos de terceros están pendientes de revisión. No se concede todavía una licencia de código abierto. Nunca publiques claves de firma, respaldos ni datos de dispositivos.

