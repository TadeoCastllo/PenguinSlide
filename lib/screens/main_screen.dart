import 'package:flutter/material.dart'; // Importa el paquete Flutter Material para usar widgets de Material Design.
import 'game_screen.dart'; // Importa la clase GameScreen para navegar a la pantalla del juego.

class MainScreen extends StatelessWidget {
  // Define la clase MainScreen que extiende StatelessWidget para la pantalla principal.
  const MainScreen({super.key}); // Constructor constante con clave opcional.

  @override // Sobrescribe el método build.
  Widget build(BuildContext context) {
    // Construye la interfaz de la pantalla principal.
    return Scaffold(
      // Retorna un Scaffold que proporciona la estructura básica de la pantalla.
      backgroundColor: const Color(
        0xFFFDECB5,
      ), // Establece el color de fondo de la pantalla a un tono crema.
      body: Center(
        // Centra el contenido en el cuerpo de la pantalla.
        child: Column(
          // Usa una columna para organizar los widgets verticalmente.
          mainAxisAlignment: MainAxisAlignment
              .center, // Alinea los hijos al centro verticalmente.
          children: [
            // Lista de widgets hijos de la columna.
            const Text(
              '🐧',
              style: TextStyle(fontSize: 80),
            ), // Muestra un emoji de pingüino como icono principal.
            const SizedBox(
              height: 20,
            ), // Agrega un espacio vertical de 20 píxeles.
            const Text(
              // Muestra el título del juego.
              'Pingüino Deslizante', // Texto del título.
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ), // Estilo del texto: grande, negrita, color gris oscuro.
            ),
            const SizedBox(
              height: 40,
            ), // Agrega un espacio vertical de 40 píxeles.
            ElevatedButton(
              // Crea un botón elevado para iniciar el juego.
              style: ElevatedButton.styleFrom(
                // Personaliza el estilo del botón.
                backgroundColor: Colors.amber, // Color de fondo ámbar.
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ), // Padding interno del botón.
                textStyle: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ), // Estilo del texto del botón.
              ),
              onPressed: () {
                // Función que se ejecuta al presionar el botón.
                // Navegar a la pantalla del juego // Comentario existente.
                Navigator.of(context).pushReplacement(
                  // Navega a la nueva pantalla reemplazando la actual.
                  MaterialPageRoute(
                    builder: (context) => const GameScreen(),
                  ), // Crea una ruta a GameScreen.
                );
              },
              child: const Text(
                '¡JUGAR!',
                style: TextStyle(color: Colors.black87),
              ), // Texto del botón con estilo.
            ),
          ],
        ),
      ),
    );
  }
}
