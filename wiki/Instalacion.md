# Instalación

1. En Android TV activa opciones de desarrollador y depuración ADB. No expongas ADB a Internet.
2. Conecta Mac y TV a la misma red. Si hay depuración inalámbrica con código, ejecuta `adb pair IP:PUERTO` y `adb connect IP:PUERTO` usando los datos de la TV.
3. Descomprime la versión candidata, ejecuta `chmod +x *.command` y `./instalar.command` desde su carpeta. Selecciona el serial mostrado o IP:puerto.
4. Verifica modelo/API. Acepta las licencias del SDK si corresponde. Prueba HOME, mando y apps antes de cambiar el inicio predeterminado.
5. Si actualizas un PerseOS ya predeterminado, ten el ZIP estable, la firma y el launcher original disponibles antes de instalar: la instalación reemplaza el APK.
