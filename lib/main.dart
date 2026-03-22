import 'package:flutter/material.dart'; // Importa el paquete Flutter Material para usar widgets y temas de Material Design.
import 'screens/main_screen.dart'; // Importa la clase MainScreen desde el directorio screens.

void main() {
  // Función principal que inicia la ejecución de la aplicación Flutter.
  runApp(
    const MyApp(),
  ); // Llama a runApp para ejecutar la aplicación con el widget raíz MyApp.
}

class MyApp extends StatelessWidget {
  // Define la clase MyApp que extiende StatelessWidget, representando la aplicación principal.
  const MyApp({
    super.key,
  }); // Constructor constante de MyApp, acepta una clave opcional para identificar el widget.

  @override // Anotación que indica que se está sobrescribiendo el método build de la clase padre.
  Widget build(BuildContext context) {
    // Método que construye y retorna el árbol de widgets de la aplicación.
    return MaterialApp(
      // Retorna un widget MaterialApp que configura la aplicación con Material Design.
      debugShowCheckedModeBanner:
          false, // Desactiva el banner de debug que aparece en la esquina superior derecha durante el desarrollo.
      title:
          'Juego Acelerómetro', // Establece el título de la aplicación, usado en el administrador de tareas o notificaciones.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
      ), // Define el tema de la aplicación usando un esquema de colores generado a partir del color ámbar.
      home:
          const MainScreen(), // Establece la pantalla inicial de la aplicación como una instancia constante de MainScreen.
    );
  }
}
