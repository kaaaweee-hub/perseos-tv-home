# Distribución APK · 1.5.0-beta1

Rama experimental; no sustituye main. La compilación automatizada produce un APK sin firma (no instalable). El asistente nativo consulta el estado de red, muestra datos básicos del hardware, guarda el perfil elegido y permite acceder a configuración, fondos y tiendas. Los perfiles son preferencias, no planes de instalación automáticos. No cambia HOME por su cuenta. El diagnóstico enumera dispositivos Android; no añade drivers. La consulta de releases informa la etiqueta remota, no instala ni descarga actualizaciones. Requiere una release pública para funcionar sin credenciales.

## Compilación local firmada

Requisitos: JDK 17, SDK platform 28 y build-tools 34.0.0. Ejecutar desde la raíz:

```bash
bash scripts/build-apk.sh
```

Para compilar un APK instalable, establecer PERSEOS_SIGNING_KEY (ruta al keystore existente), PERSEOS_KEY_ALIAS, PERSEOS_STORE_PASSWORD y PERSEOS_KEY_PASSWORD en el entorno local. No publicar ni compartir estas variables. El APK firmado se guarda en dist/PerseOS-TV.apk. Sin esas variables se genera dist/PerseOS-TV-unsigned.apk.

La clave que ya firma el APK instalado en TCL es necesaria para actualizarlo. Una nueva clave pública no es compatible con instalaciones previas firmadas por otra clave. No desinstalar para resolver diferencias sin respaldo y autorización. Antes de instalar: comparar certificados del APK instalado y del nuevo mediante apksigner. No publicar un APK de prueba como estable.

## Puertas de aceptación

- [ ] CI compila sin errores.
- [x] Firma local de Alpha compatible con instalación previa (no firma pública).
- [ ] TCL: inicio, reinicio, HOME original y recuperación.
- [x] Alpha en TCL: diez fondos, persistencia y medición puntual de memoria.
- [ ] Asistente: red conectada/desconectada, volver desde ajustes, perfil y omitir.
- [ ] D-Pad, mando, teclado y mouse: navegación y diagnóstico.
- [ ] Tiendas: disponibilidad y confirmaciones Android.
- [ ] Catálogo público: integridad, límites, errores de red.
- [ ] Actualización real: firma, versión, confirmación y recuperación.
- [ ] Licencias y auditoría de archivos históricos antes de hacer público.
- [ ] Release firmada, checksum y notas de compatibilidad.

No distribuir ROMs, BIOS ni claves. No se ha validado Google Play ni compatibilidad universal.

## Evidencia

[Validación Alpha en TCL, 4 de diciembre de 2026](validacion/TCL-2026-12-04.md). Beta pendiente de pruebas. CI corregida, resultado pendiente de confirmar.

## Beta 2 · Seguridad y autonomía

Candidata versionCode 11. UpdateCenter consulta releases públicas estables, exige un único PerseOS-TV.apk con digest SHA-256 de GitHub, limita descarga a 8 MiB y verifica paquete, SDK, versión posterior y certificados reportados por Android. Descarta el archivo tras comprobarlo; no instala todavía. Recovery abre alternativas HOME sin cambiar el predeterminado; ajustes sujetos al firmware. Connect enumera fuentes y ejes de entrada, identificación externa cuando Android la expone. Pruebas físicas pendientes. Beta1: 7/14 pruebas manuales aprobadas, PSS 20339 KiB, 7 fondos externos, HOME PerseOS y registro crash vacío; no equivale a validación prolongada. No cambiar visibilidad ni publicar claves.
