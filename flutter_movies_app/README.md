# Flutter Movies App

Una aplicación multiplataforma (Web y Móvil) construida con Flutter que permite buscar películas y ver sus detalles consumiendo la API pública de OMDb.

## Características

-  Búsqueda de películas en tiempo real.
-  Diseño responsivo (se adapta a Web y Móvil usando `GridView`).
-  Vista de detalles avanzados (Sinopsis, Año, Calificación IMDB).
-  Consumo de API REST usando `http`.

## Requisitos Previos

Antes de ejecutar este proyecto, debes tener instalado:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión estable más reciente).
- [Android Studio](https://developer.android.com/studio) (para probar en emuladores de Android).
- Google Chrome (para probar la versión Web, o brave o alguno que sea base de chromium)
- Una API Key gratuita de [OMDb API](https://www.omdbapi.com/apikey.aspx).

Con el comando FLutter doctor puedes ver que te falta en la instalacion

## Configuración Inicial

1. **Clona o descarga** este repositorio.
2. Abre una terminal en la carpeta raíz del proyecto y **descarga las dependencias**:
   ```bash
   flutter pub get
   ```
3. **Configura las variables de entorno**:
   - Crea un archivo llamado `.env` en la raíz del proyecto.
   - Añade API Key de OMDb de la siguiente manera:
     ```env
     OMDB_API_KEY=la_api_key_aqui
     ```

##  Cómo ejecutar la aplicación

Flutter permite ejecutar la misma base de código en múltiples plataformas.

### Ejecutar en la Web

La forma más rápida de probar la aplicación es usando el navegador:

1. Abre tu terminal en la carpeta del proyecto.
2. Ejecuta el siguiente comando:
   ```bash
   flutter run -d chrome
   ```
3. La aplicación se abrirá automáticamente en una nueva pestaña de navegador

### Ejecutar en Móvil (Emulador de Android)

Para ver cómo la aplicación adapta su diseño (`GridView`) a una pantalla pequeña:

1. Asegúrate de tener un emulador creado en **Android Studio** (Device Manager).
2. Abre tu terminal y verifica los emuladores disponibles:
   ```bash
   flutter emulators
   ```
3. Enciende tu emulador usando el ID que te apareció en el paso anterior (ejemplo `Pixel_9a`):
   ```bash
   flutter emulators --launch Pixel_9a
   ```
4. Espera a que el celular virtual termine de encender en tu pantalla.
5. Ejecuta la aplicación:
   ```bash
   flutter run
   ```
*(Nota: La primera vez que lo ejecutes en Android, tomará unos minutos mientras Gradle descarga dependencias y compila el APK. hay que tener demasiada paciencia, las siguientes veces será mucho más rápido).*

### Ejecutar en un Celular Android Real

1. Activa las **Opciones de Desarrollador** y la **Depuración USB** en tu celular.
2. Conecta tu celular a la computadora mediante un cable USB.
3. Verifica que Flutter reconozca tu dispositivo:
   ```bash
   flutter devices
   ```
4. Ejecuta la aplicación:
   ```bash
   flutter run
   ```

---

