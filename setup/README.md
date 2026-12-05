# PerseOS Setup 2.0 · experimental

Hecho en Chile. Asistente modular local para macOS, Linux y Windows con Python 3.10+ y ADB previamente instalado. No instala servicios residentes en la TV.

Ejecuta desde la raíz del repositorio: `python3 setup/setup.py` (Windows: `py -3 setup/setup.py`). Abre el enlace local que imprime la terminal. Primero comprueba Internet del computador y selecciona un dispositivo ADB autorizado. La TV conserva su red guardada; no se activa ni desactiva Wi-Fi de forma forzada. Si no hay conexión, usa los ajustes de red de la TV y vuelve a conectar ADB. El instalador descarga en el computador, no requiere Internet de la TV para ADB install.

El catálogo distingue instalaciones automáticas experimentales de aplicaciones que requieren Play Store. Para Moonlight solo se instala un APK de la publicación oficial de GitHub si existe un único candidato, su digest SHA-256 publicado coincide, y aapt/apksigner confirman paquete, API y firma. Si no se puede verificar, se deriva a la tienda. El digest de GitHub verifica integridad, no sustituye una identidad de firmante fijada. Se omiten apps ya instaladas. El usuario confirma el plan una vez; las operaciones compatibles ocurren en un hilo local, con progreso. Mantén abierto el proceso local. No se instalan drivers de mandos: Android gestiona USB/Bluetooth; la selección registra preferencias y ofrece diagnóstico. El emparejamiento exige interacción física. No se descarga ROM/BIOS.

El launcher existente no se actualiza por defecto; para instalar Home por primera vez utiliza el instalador anterior de macOS desde otra terminal. No se cambia HOME, no se aplica debloat. El selector de módulos es experimental y no ha sido probado en televisores. No se promete disponibilidad de APK ni soporte universal.

El catálogo local viene del checkout: ejecuta git pull manualmente antes de iniciar para actualizarlo. La versión más reciente de cada descarga compatible se consulta en su fuente oficial en el momento de ejecución. Los recursos gráficos todavía no forman parte del motor de instalación.
