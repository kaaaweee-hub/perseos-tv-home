<div align="center">

<img src="docs/media/perseos-tv-icon.png" width="164" alt="PerseOS TV, icono oficial pixel art">

# PerseOS TV

**Minimalista por diseño. Retro de corazón.**

Launcher independiente para Android TV. Una pantalla de inicio liviana, personalizable y con identidad chilena.

<img src="https://img.shields.io/badge/Hecho_en-Chile-D52B1E?style=flat-square" alt="Hecho en Chile">
<img src="https://img.shields.io/badge/Android_TV-API_26%2B-3DDC84?style=flat-square" alt="Android TV API 26+ objetivo">
<img src="https://img.shields.io/badge/Home-1.5.0--beta3-00AFC4?style=flat-square" alt="Home candidata">
<img src="https://img.shields.io/badge/Setup-2.0_experimental-DB952D?style=flat-square" alt="Setup experimental">

[**Comenzar**](#comenzar) · [Configurador](#perseos-setup) · [Fondos](#colección-de-mundos) · [Compatibilidad](#compatibilidad) · [Documentación](wiki/Home.md)

<img src="docs/media/araucania-banner.jpg" width="100%" alt="Ilustración conceptual de PerseOS TV en la Araucanía, no captura de la aplicación">

</div>

> **Estado actual:** 1.5.0-beta3 instalada en TCL BeyondTV (Android 9), con 10/10 pruebas manuales aprobadas. APK local firmado de aproximadamente 1,1 MiB; PSS promedio en reposo de 19,37 MiB. Distribución pública pendiente. Esta es una candidata de pruebas privadas, no una publicación estable.

## Identidad visual

| Midnight | Electric Blue | Neon Cyan | Ice White |
|---|---|---|---|
| `#081426` | `#15436A` | `#00E8F0` | `#EAF5F8` |

El icono oficial combina a Perseo, pixel art y un televisor retro. La ilustración de la Araucanía permanece como portada conceptual.

## Rendimiento observado en TCL

| Versión | PSS puntual | APK |
|---|---:|---:|
| Alpha 1 | 21,13 MiB | 981 KiB |
| Beta 1 | 19,86 MiB | — |
| Beta 3 · medición puntual | 35,82 MiB | ~1,1 MiB |
| Beta 3 · benchmark en reposo | 19,37 MiB promedio | ~1,1 MiB |

Beta 3: 10/10 pruebas manuales, HOME activo, registro de crashes consultado vacío. Benchmark en reposo: cuatro muestras entre 18,58 y 19,68 MiB en 110 segundos. La medición alta anterior no se reprodujo; falta evaluar memoria bajo interacción y uso prolongado. [Informe Beta 3](docs/validacion/TCL-beta3-2026-12-05.md).

## Una pantalla de inicio, no una plataforma pesada

PerseOS nació para simplificar la experiencia de televisores Android con recursos limitados. Mantiene el launcher separado de los emuladores y herramientas opcionales, sin modificar el firmware ni eliminar aplicaciones del fabricante.

<table>
<tr><td width="33%"><b>01 · Multimedia</b><br>Siete favoritos, biblioteca de aplicaciones, reloj y clima local.</td><td width="33%"><b>02 · Personalización</b><br>Fondos retro y una mascota propia, Perseo.</td><td width="33%"><b>03 · Modularidad</b><br>El usuario decide qué aplicaciones adicionales necesita.</td></tr>
<tr><td><b>04 · Control</b><br>Navegación D-Pad y diagnóstico experimental de periféricos.</td><td><b>05 · Recuperación</b><br>Regreso al HOME anterior registrado, según soporte del firmware.</td><td><b>06 · Identidad</b><br>Diseño en español, inspirado en Chile y los videojuegos de 16 bits.</td></tr>
</table>

## Arquitectura del ecosistema

```mermaid
flowchart LR
    U["Usuario"] --> W["Landing / configurador"]
    W -->|"Selección de referencia JSON"| P["Computador autorizado"]
    P --> S["Setup 2.0 experimental"]
    P --> B["Instalador Home · macOS"]
    S -->|"ADB · módulos compatibles"| T["Android TV"]
    B -->|"Compilar, firmar e instalar"| H["PerseOS Home"]
    T --- H
    H --> F["Fondos locales"]
    H --> A["Aplicaciones instaladas"]
    H --> M["Open-Meteo"]
    G["GitHub · catálogo público cuando exista"] -.-> F
    P -->|"ADB · sincronización"| F
    classDef core fill:#15436A,stroke:#00E8F0,color:#fff
    classDef experimental fill:#081426,stroke:#EAF5F8,color:#fff
    class H,T core
    class S,W experimental
```

| Módulo | Responsabilidad | Madurez |
|---|---|---|
| **Home** | Launcher Java nativo, favoritos, clima y navegación | Beta 3 validada funcionalmente en TCL |
| **Setup** | Selección de módulos, conectividad y ejecución local | Experimental |
| **Colección Retro** | Fondos locales, catálogo y descarga bajo demanda | Diez fondos disponibles en TCL |
| **Arcade** | Biblioteca propia de juegos y consolas | Planificado, no implementado |
| **Diagnóstico de entrada** | Inventario básico de dispositivos reconocidos por Android | Experimental; no instala drivers |

## Comenzar

### A. Quiero instalar o actualizar Home

Requisitos: Mac con Homebrew, acceso ADB autorizado, JDK 17 y Android SDK. El instalador puede solicitar dependencias y aceptación de licencias. Android TV API 26+ es el objetivo, no una garantía de compatibilidad.

```bash
gh repo clone kaaaweee-hub/perseos-tv-home
cd perseos-tv-home
bash instalar.command
```

Si ya tienes el repositorio, ejecuta `git pull --ff-only` desde su raíz. Conecta la TV a su red habitual, autoriza ADB y selecciona el dispositivo correcto. El emparejamiento inalámbrico puede requerir `adb pair` previamente.

```mermaid
flowchart TD
    A["TV y computador en red de confianza"] --> B["Autorizar ADB"]
    B --> C{"API y tipo TV compatibles?"}
    C -->|No| X["Detener instalación"]
    C -->|Sí| D["Registrar HOME anterior y datos de diagnóstico"]
    D --> E["Compilar APK y usar firma local"]
    E --> F{"Android acepta instalación?"}
    F -->|No| X
    F -->|Sí| G["Probar PerseOS en pantalla"]
    G --> H{"Cambiar HOME predeterminado?"}
    H -->|No| I["Conservar configuración de HOME"]
    H -->|Sí| J["Solicitar cambio y verificar resultado"]
```

**Actualización:** una instalación sobre PerseOS existente sustituye su APK antes de preguntar por HOME. No es una prueba aislada. Conserva la misma clave de firma; no desinstales para resolver una incompatibilidad de firma sin revisar primero tus datos y respaldos.

[Guía de instalación](wiki/Instalacion.md) · [Recuperación](wiki/Recuperacion.md)

### B. Quiero agregar aplicaciones opcionales

## PerseOS Setup

Asistente local para macOS, Windows y Linux con Python 3.10+ y ADB previamente instalado. No reemplaza ni actualiza Home.

```bash
python3 setup/setup.py
```

En Windows: `py -3 setup/setup.py`. Mantén abierto el proceso local mientras se ejecutan las tareas.

```mermaid
flowchart TD
    A["Comprobar Internet del computador y ADB"] --> B{"Conexión disponible?"}
    B -->|No| C["Revisar Wi-Fi habitual y autorización"]
    C --> A
    B -->|Sí| D["Elegir perfil, periféricos y aplicaciones"]
    D --> E["Confirmar plan"]
    E --> F{"Aplicación ya instalada?"}
    F -->|Sí| G["Omitir"]
    F -->|No| H{"APK oficial verificable?"}
    H -->|Sí| I["Descargar, validar e instalar mediante ADB"]
    H -->|No| J["Indicar tienda oficial"]
    G --> K["Registro de resultados"]
    I --> K
    J --> K
```

| Perfil | Componentes sugeridos |
|---|---|
| Multimedia | Sin aplicaciones adicionales obligatorias |
| Retro | RetroArch |
| Gaming | RetroArch, PPSSPP, Moonlight, Steam Link |
| Personalizado | Selección individual |

| Aplicación | Uso | Distribución actual |
|---|---|---|
| RetroArch / Lemuroid | Emulación de varias consolas | Tienda oficial |
| PPSSPP | PSP | Tienda oficial |
| DuckStation | PlayStation | Tienda oficial |
| Steam Link | Streaming desde PC | Tienda oficial |
| Moonlight | Streaming desde PC | Ruta automática experimental si el APK supera las comprobaciones |

La selección web exporta JSON de referencia, **todavía no se importa automáticamente**. El motor consulta la publicación oficial compatible al ejecutar el plan. No conecta automáticamente la TV a una red nueva, no guarda contraseñas y no descarga ROMs ni BIOS comerciales.

[Configurador web (requiere Pages habilitado)](https://kaaaweee-hub.github.io/perseos-tv-home/#setup) · [Guía Setup](setup/README.md) · [Catálogo técnico](setup/catalog.json)

## Colección de mundos

Ilustraciones originales de Perseo, inspiradas en los videojuegos de 16 bits. Los fondos adicionales están separados del APK para conservar un launcher liviano.

### TV · 7 fondos horizontales

<table>
<tr><td width="50%"><a href="wallpapers/tv/aventura-espacial.jpg"><img src="wallpapers/tv/aventura-espacial.jpg" width="100%" alt="Aventura espacial"></a><br><b>Aventura espacial</b><br>1672 × 941</td><td width="50%"><a href="wallpapers/tv/dragon-celestial.jpg"><img src="wallpapers/tv/dragon-celestial.jpg" width="100%" alt="Dragón celestial"></a><br><b>Dragón celestial</b><br>1672 × 941</td></tr>
<tr><td width="50%"><a href="wallpapers/tv/viaje-estelar.jpg"><img src="wallpapers/tv/viaje-estelar.jpg" width="100%" alt="Viaje estelar"></a><br><b>Viaje estelar</b><br>1672 × 941</td><td width="50%"><a href="wallpapers/tv/iquique-retro.jpg"><img src="wallpapers/tv/iquique-retro.jpg" width="100%" alt="Iquique retro"></a><br><b>Iquique retro</b><br>1672 × 941</td></tr>
<tr><td width="50%"><a href="wallpapers/tv/guardian-del-mar.jpg"><img src="wallpapers/tv/guardian-del-mar.jpg" width="100%" alt="Guardián del mar"></a><br><b>Guardián del mar</b><br>1672 × 941</td><td width="50%"><a href="wallpapers/tv/ciudad-neon.jpg"><img src="wallpapers/tv/ciudad-neon.jpg" width="100%" alt="Ciudad neón"></a><br><b>Ciudad neón</b><br>1672 × 941</td></tr>
<tr><td width="50%"><a href="wallpapers/tv/hogar-de-perseo.jpg"><img src="wallpapers/tv/hogar-de-perseo.jpg" width="100%" alt="Hogar de Perseo"></a><br><b>Hogar de Perseo</b><br>1672 × 941</td></tr>
</table>

### Celular · 6 fondos verticales

<table>
<tr><td width="33%"><a href="wallpapers/movil/sakura.jpg"><img src="wallpapers/movil/sakura.jpg" width="100%" alt="Sakura"></a><br><b>Sakura</b><br>941 × 1672</td><td width="33%"><a href="wallpapers/movil/bosque-esmeralda.jpg"><img src="wallpapers/movil/bosque-esmeralda.jpg" width="100%" alt="Bosque esmeralda"></a><br><b>Bosque esmeralda</b><br>941 × 1672</td><td width="33%"><a href="wallpapers/movil/reino-dorado.jpg"><img src="wallpapers/movil/reino-dorado.jpg" width="100%" alt="Reino dorado"></a><br><b>Reino dorado</b><br>941 × 1672</td></tr>
<tr><td width="33%"><a href="wallpapers/movil/atlantis.jpg"><img src="wallpapers/movil/atlantis.jpg" width="100%" alt="Atlantis"></a><br><b>Atlantis</b><br>941 × 1672</td><td width="33%"><a href="wallpapers/movil/reino-carmesi.jpg"><img src="wallpapers/movil/reino-carmesi.jpg" width="100%" alt="Reino carmesí"></a><br><b>Reino carmesí</b><br>941 × 1672</td><td width="33%"><a href="wallpapers/movil/mundo-helado.jpg"><img src="wallpapers/movil/mundo-helado.jpg" width="100%" alt="Mundo helado"></a><br><b>Mundo helado</b><br>941 × 1672</td></tr>
</table>


Los tres fondos históricos siguen integrados en el APK. Los siete horizontales adicionales se pueden sincronizar mediante ADB en PerseOS 1.4.1-rc1; los verticales son para celulares. La descarga directa requiere un catálogo accesible sin autenticación. No se guardan credenciales en la TV.

```mermaid
flowchart LR
 A[Menú PerseOS] --> B[Fondos de pantalla]
 B --> C[Integrados o locales]
 B --> D[Catálogo en línea]
 D --> E[Descarga y SHA-256]
 E --> C
 C --> F[Vista previa]
 F --> G[Aplicar]
 F --> H[Eliminar si es local]
```

[Catálogo TV](wallpapers/tv/catalog.json) · [Catálogo móvil](wallpapers/movil/catalog.json) · [Guía de fondos](wallpapers/README.md)

## Compatibilidad

| Dispositivo / periférico | Estado |
|---|---|
| TCL BeyondTV, Android 9 | Beta 3 instalada y 10/10 pruebas manuales |
| Google TV, Xiaomi, Caixun, Sony | Objetivo, pendiente de pruebas físicas |
| Android TV API 26+ | Requisito mínimo declarado |
| VIDAA, Tizen, webOS, Roku | No compatibles |
| Mando D-Pad | Validada en TCL |
| Xbox, DualShock 4, DualSense, Nintendo, Bluetooth genérico | Diagnóstico básico; compatibilidad según firmware |
| DualShock 3 | Experimental; no se promete emparejamiento |
| Teclado, mouse USB/Bluetooth, 2.4 GHz, Air Mouse | Selección y diagnóstico; navegación pendiente de validación específica |

No se han realizado benchmarks comparativos ni certificaciones de rendimiento. Consulta la [matriz de compatibilidad](wiki/Compatibilidad.md) y el [plan de pruebas](wiki/Pruebas.md).

## Versiones y evolución

| Versión | Estado |
|---|---|
| [1.3.0](releases/PerseOS-TV-Home-v1.3.0.zip) | Referencia estable en TCL; archivo histórico |
| 1.4.0-rc1 | Candidata anterior; instalación constatada por el usuario |
| 1.4.1-rc1 | Colección de mundos; versión histórica |
| 1.5.0-alpha1 | Primer APK autónomo validado |
| 1.5.0-beta1 | Validación parcial y rendimiento |
| 1.5.0-beta2 | Seguridad y diagnóstico; compilación CI exitosa |
| **1.5.0-beta3** | Identidad oficial y validación funcional TCL |
| Setup 2.0 | Asistente experimental independiente |

- [x] Home básico y documentación inicial
- [x] Código del selector ampliable de fondos
- [x] Configurador local y web experimental
- [x] Publicación de los trece fondos adicionales
- [x] APK autónomo y compilación CI (Beta 2)
- [x] Identidad oficial y validación funcional Beta 3
- [ ] Validar memoria bajo interacción y uso prolongado
- [ ] Validación de descargas, almacenamiento y recuperación
- [ ] Pruebas con mandos, teclado y mouse
- [ ] Importación automática del JSON de la landing
- [ ] Biblioteca Arcade y ampliación del catálogo de aplicaciones
- [ ] Revisión de licencias, firma de distribución y lanzamiento público

[Historial de cambios](CHANGELOG.md)

## Recuperación y seguridad

Para recuperar el launcher anterior registrado:

```bash
bash restaurar.command
```

La recuperación depende del soporte del firmware y no equivale a un downgrade del APK. Conserva la clave local y los respaldos fuera de GitHub. El asistente no debe descargar APK de orígenes arbitrarios ni modificar el firmware. Las verificaciones actuales de integridad no sustituyen una política de identidad de firmantes fijada.

## Documentación y código

| Ruta | Contenido |
|---|---|
| [src/](src/) · [res/](res/) | Launcher Java y recursos Android |
| [assets/](assets/) | Fondos integrados |
| [setup/](setup/) | Motor local, interfaz y catálogo |
| [wallpapers/](wallpapers/) | Colección y guía de sincronización |
| [docs/](docs/) | Landing y documentación web |
| [wiki/](wiki/Home.md) | Instalación, uso, arquitectura, recuperación y pruebas |
| [releases/](releases/) | Archivo histórico |
| [CHANGELOG.md](CHANGELOG.md) | Evolución por versión |

## Créditos y distribución

PerseOS TV es un proyecto independiente creado en Chile. Clima: [Open-Meteo](https://open-meteo.com/). Android TV y las marcas de aplicaciones y mandos pertenecen a sus titulares. No existe afiliación oficial con ellos.

La licencia pública del código y las condiciones de distribución de gráficos y recursos externos siguen pendientes de revisión. El acceso al repositorio no implica una licencia de código abierto.

<div align="center">

**PerseOS TV · Hecho en Chile 🇨🇱**

Minimalista por diseño. Retro de corazón.

</div>

## APK autónomo · Beta 3

Asistente nativo, Update (verificación previa, sin instalación autónoma), Recovery (abrir otro HOME y ajustes) y Connect (diagnóstico). El acceso a los módulos fue validado, no todas sus operaciones. Compilación local firmada para pruebas privadas; CI genera APK sin firma. Consulta [guía de distribución](docs/APK.md) y [validación Beta 3](docs/validacion/TCL-beta3-2026-12-05.md).