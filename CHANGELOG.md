# 1.5.0-beta3 · Identidad visual

- Nuevo icono oficial aportado por el autor, conservado sin redibujar.
- Banner Android TV 320 × 180 y cinco densidades de icono.
- Identidad en README, landing y Setup. Mascota interna y funciones de Beta 2 conservadas.
- Candidata pendiente de compilación y pruebas físicas.

# 1.4.1-rc1 · Colección de mundos

- Conserva los tres fondos originales y su selección previa.
- Selector de fondos locales con previsualización, aplicación y eliminación.
- Catálogo HTTPS de GitHub y descarga bajo demanda con SHA-256 y límite de tamaño. Requiere repositorio público y catálogo publicado; para el repositorio privado, importar mediante ADB a Android/data/org.perseos.tv/files/wallpapers.
- Decodificación fuera del hilo de interfaz, con muestreo de imágenes grandes.
- Candidata sin compilación ni pruebas físicas confirmadas.

# Cambios

## 1.4.0-rc1 — candidato
- Selección ADB y comprobación API/TV sin exigir TCL.
- Escalado de interfaz según resolución de referencia 960×540.
- Ciudad configurable entre siete ciudades chilenas.
- Respaldos por identificador ADB; restauración no destructiva del HOME anterior.
- Documentación, landing y paquete estable 1.3.0.
- Pendiente: compilación Android, navegación real, compatibilidad HDMI, pruebas multi-TV, descubrimiento más allá de mDNS ADB y perfiles de debloat por fabricante.

## 1.3.0 — estable en TCL
Dock compacto, iconos simplificados, clima, menú lateral y bienvenida Perseo. Aceptación visual comunicada por el usuario.
