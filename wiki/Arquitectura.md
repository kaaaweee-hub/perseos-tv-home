# Arquitectura

`Home.java` contiene Activity, vistas nativas, navegación, preferencias y cliente meteorológico. El instalador macOS compila con aapt, javac, d8, zipalign y apksigner. `device.command` selecciona ADB y verifica API/TV. `restaurar.command` recupera HOME. El launcher no ejecuta comandos privilegiados ni debloat. Próximos módulos separados: Studio (temas), Optimizer (perfiles auditados por fabricante), Manager (administración). No están implementados en esta edición.
