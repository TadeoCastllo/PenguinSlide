# Pingüino Deslizante (Juego Acelerómetro)

**Pingüino Deslizante** es un divertido juego desarrollado en Flutter que utiliza el acelerómetro de tu dispositivo para controlar el movimiento de un simpático pingüino a través de diferentes niveles.

## Características Principales

- **Control por Movimiento:** Inclina tu dispositivo para mover al pingüino por la pantalla gracias a la integración del paquete `sensors_plus`.
- **Sistema de Niveles:** Supera niveles que aumentan progresivamente su dificultad, añadiendo más obstáculos con cada victoria.
- **Detección de Colisiones:** Dirígete a la meta y evita chocar con las estrellas dispersas por el nivel para no perder.
- **Físicas y Límites:** Movimiento dinámico con simulación de fricción y colisiones con los bordes de la pantalla.

## Capturas de Pantalla

A continuación, se muestran algunas imágenes del juego:

### Pantalla Principal
![Pantalla Principal](assets/screenshots/mainscreen.jpg)

### Pantalla de Juego
![Pantalla de Juego](assets/screenshots/gamescreen.jpg)

### Nivel Completado
![Nivel Completado](assets/screenshots/level_success.jpg)

### Fin del Juego (Obstáculo)
![Nivel Fallido](assets/screenshots/level_fail.jpg)

## Tecnologías Utilizadas

- **Flutter / Dart:** Framework y lenguaje de programación principales.
- **sensors_plus:** Para acceder y leer los datos del acelerómetro del dispositivo.

## Cómo Ejecutar el Proyecto

1. Asegúrate de tener [Flutter](https://docs.flutter.dev/get-started/install) instalado y configurado en tu entorno.
2. Descarga o clona el código fuente.
3. Ejecuta el comando `flutter pub get` en la raíz del proyecto para descargar e instalar las dependencias necesarias.
4. Conecta un dispositivo físico (altamente recomendado para probar el acelerómetro) o abre un emulador que soporte simulación de sensores.
5. Ejecuta `flutter run` para iniciar la aplicación.
