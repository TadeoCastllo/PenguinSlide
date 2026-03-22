import 'package:flutter/material.dart'; // Importa el paquete Flutter Material para widgets de UI.
import 'package:sensors_plus/sensors_plus.dart'; // Importa el paquete sensors_plus para acceder a los sensores del dispositivo, como el acelerómetro.
import 'dart:async'; // Importa la biblioteca dart:async para usar StreamSubscription y Timer.
import 'dart:math'; // Importa dart:math para usar Random y operaciones matemáticas.
import 'main_screen.dart'; // Importa MainScreen para navegar de vuelta al menú principal.

class GameScreen extends StatefulWidget {
  // Define GameScreen como un StatefulWidget porque el estado cambia durante el juego.
  const GameScreen({super.key}); // Constructor constante.

  @override // Sobrescribe createState.
  State<GameScreen> createState() => _GameScreenState(); // Crea el estado asociado.
}

class _GameScreenState extends State<GameScreen> {
  // Clase privada del estado de GameScreen.
  StreamSubscription<AccelerometerEvent>?
  _accelerometerSubscription; // Suscripción al stream del acelerómetro para escuchar eventos.
  Timer?
  _gameLoop; // Timer para el bucle del juego que actualiza la posición periódicamente.
  final Random _random =
      Random(); // Instancia de Random para generar posiciones aleatorias.

  double posX = 0; // Posición X del jugador (pingüino).
  double posY = 0; // Posición Y del jugador.
  double velX = 0; // Velocidad en X del jugador.
  double velY = 0; // Velocidad en Y del jugador.
  final double playerSize = 40.0; // Tamaño del jugador en píxeles.

  bool isPlaying = true; // Indica si el juego está activo.
  bool isInitialized = false; // Indica si el nivel ha sido inicializado.
  int nivelActual = 1; // Número del nivel actual.

  List<Rect> obstacles = []; // Lista de rectángulos que representan obstáculos.
  Rect goal = Rect.zero; // Rectángulo que representa la meta.

  @override // Sobrescribe initState.
  void initState() {
    // Método llamado cuando el widget se inserta en el árbol.
    super.initState(); // Llama al initState de la clase padre.
    _accelerometerSubscription = accelerometerEventStream().listen((
      AccelerometerEvent event,
    ) {
      // Escucha el stream del acelerómetro.
      if (!isPlaying) return; // Si no está jugando, ignora.
      velX -= event.x * 0.2; // Actualiza velocidad X basada en el acelerómetro.
      velY += event.y * 0.2; // Actualiza velocidad Y.
    });

    _gameLoop = Timer.periodic(
      const Duration(milliseconds: 16),
      updateGame,
    ); // Inicia el timer del bucle del juego cada 16ms (~60 FPS).
  }

  void updateGame(Timer timer) {
    // Función llamada periódicamente para actualizar el juego.
    if (!isPlaying || !isInitialized) return; // Si no está jugando o no inicializado, sale.

    setState(() {
      // Actualiza el estado para redibujar la UI.
      posX += velX; // Actualiza posición X con velocidad.
      posY += velY; // Actualiza posición Y.
      velX *= 0.92; // Aplica fricción a la velocidad X.
      velY *= 0.92; // Aplica fricción a la velocidad Y.

      final size = MediaQuery.of(
        context,
      ).size; // Obtiene el tamaño de la pantalla.
      double maxY =
          size.height - playerSize - 80; // Calcula el límite Y máximo.
      double maxX = size.width - playerSize; // Calcula el límite X máximo.

      if (posX < 0) {
        posX = 0;
        velX = 0;
      } // Limita posición X izquierda y detiene velocidad.
      if (posX > maxX) {
        posX = maxX;
        velX = 0;
      } // Limita posición X derecha.
      if (posY < 0) {
        posY = 0;
        velY = 0;
      } // Limita posición Y arriba.
      if (posY > maxY) {
        posY = maxY;
        velY = 0;
      } // Limita posición Y abajo.

      checkCollisions(); // Verifica colisiones.
    });
  }

  void checkCollisions() {
    // Función para verificar colisiones.
    Rect playerHitbox = Rect.fromLTWH(
      posX,
      posY,
      playerSize,
      playerSize,
    ); // Crea el rectángulo del jugador.

    for (var obs in obstacles) {
      // Itera sobre obstáculos.
      if (playerHitbox.overlaps(obs.deflate(10))) {
        // Si se superpone con un obstáculo (con margen).
        mostrarDialogo(
          "¡Oh no! 💥",
          "Chocaste con una estrella en el nivel $nivelActual.",
          false,
        ); // Muestra diálogo de derrota.
        return; // Sale de la función.
      }
    }

    if (playerHitbox.overlaps(goal.deflate(15))) {
      // Si llega a la meta (con margen).
      mostrarDialogo(
        "¡Nivel $nivelActual completado! 🎉",
        "Prepárate para el siguiente desafío.",
        true,
      ); // Muestra diálogo de victoria.
    }
  }

  void mostrarDialogo(String titulo, String mensaje, bool avanzaNivel) {
    // Función para mostrar diálogos.
    isPlaying = false; // Pausa el juego.
    velX = 0; // Detiene velocidad X.
    velY = 0; // Detiene velocidad Y.

    showDialog(
      // Muestra un diálogo.
      context: context, // Contexto de la aplicación.
      barrierDismissible: false, // No permite cerrar tocando fuera.
      builder: (context) => AlertDialog(
        // Construye el AlertDialog.
        title: Text(titulo), // Título del diálogo.
        content: Text(mensaje), // Contenido del diálogo.
        actions: [
          // Acciones del diálogo.
          TextButton(
            // Botón de texto.
            onPressed: () {
              // Al presionar.
              Navigator.of(context).pop(); // Cierra el diálogo.
              if (avanzaNivel) {
                // Si avanza nivel.
                nivelActual++; // Incrementa nivel.
              } else {
                // Si no.
                nivelActual = 1; // Reinicia a nivel 1.
              }
              prepararNivel(); // Prepara el nuevo nivel.
            },
            child: Text(
              avanzaNivel ? "Siguiente Nivel" : "Reintentar",
            ), // Texto del botón.
          ),
          if (!avanzaNivel) // Si no avanza, agrega botón extra.
            TextButton(
              // Botón para salir.
              onPressed: () {
                // Al presionar.
                Navigator.of(context).pushReplacement(
                  // Navega al menú reemplazando.
                  MaterialPageRoute(
                    builder: (context) => const MainScreen(),
                  ), // Ruta a MainScreen.
                );
              },
              child: const Text(
                "Salir al Menú",
                style: TextStyle(color: Colors.red),
              ), // Texto rojo.
            ),
        ],
      ),
    );
  }

  void prepararNivel() {
    // Función para preparar un nuevo nivel.
    setState(() {
      // Actualiza estado.
      final size = MediaQuery.of(context).size; // Tamaño de pantalla.

      posX = size.width / 2 - (playerSize / 2); // Centra X del jugador.
      posY = 50; // Posición Y inicial.
      velX = 0; // Velocidad X inicial.
      velY = 0; // Velocidad Y inicial.

      double goalX =
          _random.nextDouble() *
          (size.width - 80); // Posición X aleatoria para la meta.
      goal = Rect.fromLTWH(
        goalX,
        size.height - 200,
        80,
        80,
      ); // Crea rectángulo de la meta.

      obstacles.clear(); // Limpia obstáculos anteriores.
      int cantidadObstaculos =
          2 + nivelActual; // Calcula cantidad de obstáculos basada en nivel.

      for (int i = 0; i < cantidadObstaculos; i++) {
        // Bucle para crear obstáculos.
        double obsY =
            120 +
            _random.nextDouble() * (size.height - 400); // Posición Y aleatoria.
        double obsX =
            _random.nextDouble() * (size.width - 60); // Posición X aleatoria.
        obstacles.add(Rect.fromLTWH(obsX, obsY, 60, 60)); // Agrega obstáculo.
      }

      isPlaying = true; // Activa el juego.
      isInitialized = true; // Marca como inicializado.
    });
  }

  @override // Sobrescribe dispose.
  void dispose() {
    // Método llamado cuando el widget se elimina.
    _accelerometerSubscription
        ?.cancel(); // Cancela la suscripción al acelerómetro.
    _gameLoop?.cancel(); // Cancela el timer del bucle.
    super.dispose(); // Llama al dispose de la clase padre.
  }

  @override // Sobrescribe build.
  Widget build(BuildContext context) {
    // Construye la UI.
    if (!isInitialized) {
      // Si no está inicializado.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Después del frame.
        prepararNivel(); // Prepara el nivel.
      });
    }

    return Scaffold(
      // Retorna Scaffold.
      appBar: AppBar(
        // Barra superior.
        backgroundColor: Colors.amber, // Color ámbar.
        title: Text('Nivel $nivelActual'), // Título con nivel.
        leading: IconButton(
          // Botón a la izquierda.
          icon: const Icon(Icons.home), // Icono de casa.
          onPressed: () {
            // Al presionar.
            Navigator.of(context).pushReplacement(
              // Navega al menú.
              MaterialPageRoute(
                builder: (context) => const MainScreen(),
              ), // Ruta a MainScreen.
            );
          },
        ),
      ),
      backgroundColor: const Color(0xFFFDECB5), // Color de fondo.
      body: !isInitialized
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              // Si no inicializado, muestra loading, sino Stack.
              children: [
                // Hijos del Stack.
                Positioned(
                  // Posiciona la meta.
                  left: goal.left,
                  top: goal.top, // Posición.
                  child: Container(
                    // Contenedor.
                    width: goal.width,
                    height: goal.height, // Tamaño.
                    decoration: BoxDecoration(
                      // Decoración.
                      shape: BoxShape.circle, // Circular.
                      border: Border.all(
                        color: Colors.black54,
                        width: 2,
                      ), // Borde.
                    ),
                  ),
                ),
                ...obstacles.map(
                  (obs) => Positioned(
                    // Mapea obstáculos a Positioned.
                    left: obs.left,
                    top: obs.top, // Posición.
                    child: Icon(
                      Icons.star_border,
                      size: obs.width,
                      color: Colors.black87,
                    ), // Icono de estrella.
                  ),
                ),
                Positioned(
                  // Posiciona al jugador.
                  left: posX,
                  top: posY, // Posición.
                  child: SizedBox(
                    // Caja de tamaño.
                    width: playerSize,
                    height: playerSize, // Tamaño.
                    child: const Text(
                      '🐧',
                      style: TextStyle(fontSize: 32),
                    ), // Emoji del pingüino.
                  ),
                ),
              ],
            ),
    );
  }
}
