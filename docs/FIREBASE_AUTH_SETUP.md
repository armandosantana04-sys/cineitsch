# Configurar Firebase Authentication en CineItsch

La autenticación usa Firebase Authentication con correo y contraseña. Cada desarrollador debe vincular su propia configuración de Firebase; no se deben subir credenciales privadas ni archivos de configuración de otro proyecto.

## 1. Crear el proyecto de Firebase

1. Entra a https://console.firebase.google.com/ y crea un proyecto para CineItsch.
2. Agrega una aplicación Android.
3. Usa el identificador de paquete actual del proyecto: `com.example.e301_cinemapedia` (está definido en `android/app/build.gradle.kts`).
4. En Firebase Console, abre **Authentication > Sign-in method** y habilita **Correo electrónico/Contraseña**.

> Si cambias el identificador de paquete antes de publicar la app, registra ese nuevo identificador en Firebase y vuelve a ejecutar la configuración.

## 2. Vincular Flutter con Firebase

Desde la raíz del proyecto ejecuta:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Selecciona el proyecto de Firebase que creaste y la plataforma Android (agrega iOS también si vas a compilar para iPhone). El comando genera `lib/firebase_options.dart` y los archivos de configuración nativos correspondientes.

No inventes ni copies el archivo `firebase_options.dart` de otro proyecto: debe corresponder a tu proyecto Firebase.

## 3. Instalar dependencias y ejecutar

```bash
flutter pub get
flutter run
```

## 4. Funcionalidades implementadas

- Registro con nombre, correo y contraseña.
- Inicio y cierre de sesión.
- Persistencia de sesión administrada por Firebase Auth.
- Validaciones básicas y mensajes de error en español.
- Recuperación de contraseña por correo.
- Protección de las rutas principales: sin sesión, la app redirige al acceso.
- Pantalla de cuenta con correo y cierre de sesión.

## 5. Prueba manual

1. Abre CineItsch y crea una cuenta de prueba.
2. Comprueba que ingresa a Inicio después del registro.
3. Cierra y vuelve a abrir la aplicación; debe conservar la sesión.
4. Entra a **Mi cuenta** y cierra sesión.
5. Comprueba que las rutas principales regresan a la pantalla de acceso.
6. Intenta registrar nuevamente el mismo correo y verifica el mensaje de cuenta existente.
7. Prueba la recuperación de contraseña con un correo registrado.

La configuración generada por FlutterFire es específica de cada proyecto Firebase. No se debe considerar terminada la integración hasta completar estos pasos y ejecutar la prueba en un dispositivo.
