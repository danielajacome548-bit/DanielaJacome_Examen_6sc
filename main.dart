// Importa el paquete principal de widgets Material Design de Flutter
import 'package:flutter/material.dart';

// Constante con el nombre de usuario válido: REEMPLAZA por TU nombre y apellido
const String usuarioValido = 'danielajacome';
// Constante con la contraseña válida del examen
const String claveValida = '12345';
// Color verde corporativo de AgroInsumos usado en toda la app
const Color verdeAgro = Color(0xFF36955E);

// Función principal: punto de entrada de la aplicación
void main() {
  // Ejecuta la aplicación inflando el widget raíz MiApp
  runApp(const MiApp());
}

// Widget raíz de la app; no cambia de estado, por eso es StatelessWidget
class MiApp extends StatelessWidget {
  // Constructor constante que recibe la key opcional del widget
  const MiApp({super.key});

  // Método build: describe la interfaz de este widget
  @override
  Widget build(BuildContext context) {
    // MaterialApp configura el tema y la pantalla inicial
    return MaterialApp(
      // Oculta la cinta roja "debug" de la esquina
      debugShowCheckedModeBanner: false,
      // Título interno de la aplicación
      title: 'AgroInsumos',
      // Tema visual general
      theme: ThemeData(
        // Genera la paleta de colores a partir del verde corporativo
        colorScheme: ColorScheme.fromSeed(seedColor: verdeAgro),
        // Activa Material 3
        useMaterial3: true,
      ),
      // La primera pantalla que se muestra es el Login
      home: const LoginScreen(),
    );
  }
}

// ===================== PARTE 1: PANTALLA DE LOGIN =====================

// Pantalla de Login: StatefulWidget según lo solicitado
class LoginScreen extends StatefulWidget {
  // Constructor constante con key
  const LoginScreen({super.key});

  // Crea el objeto de estado asociado a esta pantalla
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Clase de estado de la pantalla de Login
class _LoginScreenState extends State<LoginScreen> {
  // Controlador que lee el texto del campo Usuario
  final TextEditingController ctrlUsuario = TextEditingController();
  // Controlador que lee el texto del campo Contraseña
  final TextEditingController ctrlClave = TextEditingController();

  // dispose libera los controladores cuando la pantalla se destruye
  @override
  void dispose() {
    // Libera la memoria del controlador de usuario
    ctrlUsuario.dispose();
    // Libera la memoria del controlador de contraseña
    ctrlClave.dispose();
    // Llama al dispose de la clase padre
    super.dispose();
  }

  // Método build: dibuja la interfaz del Login
  @override
  Widget build(BuildContext context) {
    // Scaffold es la estructura base de la pantalla
    return Scaffold(
      // Barra superior con el título pedido
      appBar: AppBar(
        // Título de la barra
        title: const Text('Acceso · AgroInsumos'),
        // Fondo verde de la barra
        backgroundColor: verdeAgro,
        // Texto e iconos en blanco
        foregroundColor: Colors.white,
      ),
      // Cuerpo con margen alrededor
      body: Padding(
        // Margen de 24 píxeles en todos los lados
        padding: const EdgeInsets.all(24),
        // Column apila los widgets verticalmente
        child: Column(
          // Alinea los hijos al inicio (arriba) del eje vertical
          mainAxisAlignment: MainAxisAlignment.start,
          // Lista de widgets hijos
          children: [
            // Espacio vertical de 24 píxeles
            const SizedBox(height: 24),
            // Campo de texto para el usuario
            TextField(
              // Asocia el controlador de usuario
              controller: ctrlUsuario,
              // Decoración del campo
              decoration: const InputDecoration(
                // Etiqueta flotante del campo
                labelText: 'Usuario',
                // Borde rectangular alrededor del campo
                border: OutlineInputBorder(),
              ),
            ),
            // Espacio vertical de 16 píxeles
            const SizedBox(height: 16),
            // Campo de texto para la contraseña
            TextField(
              // Asocia el controlador de contraseña
              controller: ctrlClave,
              // Oculta los caracteres escritos
              obscureText: true,
              // Decoración del campo
              decoration: const InputDecoration(
                // Etiqueta flotante del campo
                labelText: 'Contraseña',
                // Borde rectangular alrededor del campo
                border: OutlineInputBorder(),
              ),
            ),
            // Espacio vertical de 24 píxeles
            const SizedBox(height: 24),
            // SizedBox para que el botón ocupe todo el ancho
            SizedBox(
              // Ancho infinito = todo el ancho disponible
              width: double.infinity,
              // Alto fijo del botón
              height: 48,
              // Botón elevado "Ingresar"
              child: ElevatedButton(
                // Estilo del botón
                style: ElevatedButton.styleFrom(
                  // Color de fondo verde
                  backgroundColor: verdeAgro,
                  // Color del texto blanco
                  foregroundColor: Colors.white,
                ),
                // Al presionar "Ingresar", validamos las credenciales
                onPressed: () {
                  // Si usuario y clave coinciden con los válidos
                  if (ctrlUsuario.text == usuarioValido &&
                      ctrlClave.text == claveValida) {
                    // Credenciales correctas: navegamos y enviamos el usuario
                    Navigator.push(
                      // Contexto actual
                      context,
                      // Ruta con transición propia de Material
                      MaterialPageRoute(
                        // Construye la pantalla de Registro pasando el usuario
                        builder: (context) =>
                            RegistroScreen(usuario: ctrlUsuario.text),
                      ),
                    );
                  } else {
                    // Credenciales incorrectas: avisamos con un SnackBar
                    ScaffoldMessenger.of(context).showSnackBar(
                      // Mensaje de error solicitado
                      const SnackBar(
                        content: Text('Usuario o contraseña incorrectos'),
                      ),
                    );
                  }
                },
                // Texto del botón
                child: const Text('INGRESAR'),
              ),
            ),
            // Espacio vertical de 24 píxeles
            const SizedBox(height: 24),
            // Texto de ayuda en gris
            const Text(
              // Pista para el usuario
              'Usuario: tu nombre y apellido · Clave: 1234',
              // Estilo del texto de ayuda
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// ============= PARTE 2: PANTALLA DE REGISTRO DE CLIENTE =============

// Pantalla de Registro: StatefulWidget porque su contenido cambia con setState
class RegistroScreen extends StatefulWidget {
  // Campo final que guarda el usuario recibido desde el Login
  final String usuario;

  // Constructor: exige el usuario como parámetro con nombre
  const RegistroScreen({super.key, required this.usuario});

  // Crea el objeto de estado asociado a esta pantalla
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

// Clase de estado de la pantalla de Registro
class _RegistroScreenState extends State<RegistroScreen> {
  // Controlador del campo Nombre completo
  final TextEditingController ctrlNombre = TextEditingController();
  // Controlador del campo Cédula
  final TextEditingController ctrlCedula = TextEditingController();
  // Controlador del campo Ciudad
  final TextEditingController ctrlCiudad = TextEditingController();
  // Texto con los datos a mostrar; vacío al inicio
  String datos = '';

  // dispose libera los controladores al cerrar la pantalla
  @override
  void dispose() {
    // Libera el controlador de nombre
    ctrlNombre.dispose();
    // Libera el controlador de cédula
    ctrlCedula.dispose();
    // Libera el controlador de ciudad
    ctrlCiudad.dispose();
    // Llama al dispose de la clase padre
    super.dispose();
  }

  // Método build: dibuja la interfaz del Registro
  @override
  Widget build(BuildContext context) {
    // Scaffold propio de esta pantalla
    return Scaffold(
      // Barra superior con el título pedido
      appBar: AppBar(
        // Título de la barra
        title: const Text('Registro de Cliente'),
        // Fondo verde de la barra
        backgroundColor: verdeAgro,
        // Texto e iconos en blanco
        foregroundColor: Colors.white,
      ),
      // Permite desplazar el contenido si el teclado ocupa espacio
      body: SingleChildScrollView(
        // Margen alrededor del contenido
        padding: const EdgeInsets.all(24),
        // Column apila los widgets verticalmente
        child: Column(
          // Alinea los hijos a la izquierda
          crossAxisAlignment: CrossAxisAlignment.start,
          // Lista de widgets hijos
          children: [
            // Saludo con el usuario recibido (widget.usuario)
            Text(
              // Texto interpolado con el nombre de usuario
              'Bienvenido, ${widget.usuario}',
              // Estilo del saludo
              style: const TextStyle(
                // Color verde corporativo
                color: verdeAgro,
                // Texto en negrita
                fontWeight: FontWeight.bold,
                // Tamaño de letra
                fontSize: 16,
              ),
            ),
            // Espacio vertical de 16 píxeles
            const SizedBox(height: 16),
            // Campo de texto para el nombre completo
            TextField(
              // Asocia el controlador de nombre
              controller: ctrlNombre,
              // Decoración del campo
              decoration: const InputDecoration(
                // Etiqueta del campo
                labelText: 'Nombre completo',
                // Borde rectangular
                border: OutlineInputBorder(),
              ),
            ),
            // Espacio vertical de 12 píxeles
            const SizedBox(height: 12),
            // Campo de texto para la cédula
            TextField(
              // Asocia el controlador de cédula
              controller: ctrlCedula,
              // Muestra el teclado numérico
              keyboardType: TextInputType.number,
              // Decoración del campo
              decoration: const InputDecoration(
                // Etiqueta del campo
                labelText: 'Cédula',
                // Borde rectangular
                border: OutlineInputBorder(),
              ),
            ),
            // Espacio vertical de 12 píxeles
            const SizedBox(height: 12),
            // Campo de texto para la ciudad
            TextField(
              // Asocia el controlador de ciudad
              controller: ctrlCiudad,
              // Decoración del campo
              decoration: const InputDecoration(
                // Etiqueta del campo
                labelText: 'Ciudad',
                // Borde rectangular
                border: OutlineInputBorder(),
              ),
            ),
            // Espacio vertical de 16 píxeles
            const SizedBox(height: 16),
            // SizedBox para que el botón ocupe todo el ancho
            SizedBox(
              // Ancho completo disponible
              width: double.infinity,
              // Alto fijo del botón
              height: 48,
              // Botón "Mostrar datos"
              child: ElevatedButton(
                // Estilo del botón
                style: ElevatedButton.styleFrom(
                  // Fondo verde
                  backgroundColor: verdeAgro,
                  // Texto blanco
                  foregroundColor: Colors.white,
                ),
                // Al presionar "Mostrar datos", leemos los campos y refrescamos
                onPressed: () {
                  // setState avisa a Flutter que debe redibujar la pantalla
                  setState(() {
                    // Armamos el texto con los .text de cada controlador
                    datos = 'Nombre: ${ctrlNombre.text}\n'
                        'Cédula: ${ctrlCedula.text}\n'
                        'Ciudad: ${ctrlCiudad.text}';
                  });
                },
                // Texto del botón
                child: const Text('MOSTRAR DATOS'),
              ),
            ),
            // Espacio vertical de 16 píxeles
            const SizedBox(height: 16),
            // Solo dibuja la tarjeta si ya hay datos (datos no está vacío)
            if (datos.isNotEmpty)
            // Contenedor con borde y fondo verde claro
              Container(
                // Ancho completo
                width: double.infinity,
                // Margen interno de 16 píxeles
                padding: const EdgeInsets.all(16),
                // Decoración de la tarjeta
                decoration: BoxDecoration(
                  // Fondo verde muy claro
                  color: const Color(0xFFEAF5EE),
                  // Borde verde corporativo
                  border: Border.all(color: verdeAgro),
                  // Esquinas redondeadas
                  borderRadius: BorderRadius.circular(8),
                ),
                // Columna con el título y los datos
                child: Column(
                  // Alinea los textos a la izquierda
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Lista de hijos
                  children: [
                    // Título de la tarjeta
                    const Text(
                      // Texto del título
                      'DATOS REGISTRADOS',
                      // Estilo en negrita y verde
                      style: TextStyle(
                        // Negrita
                        fontWeight: FontWeight.bold,
                        // Color verde
                        color: verdeAgro,
                      ),
                    ),
                    // Espacio vertical de 8 píxeles
                    const SizedBox(height: 8),
                    // Muestra Nombre, Cédula y Ciudad guardados en "datos"
                    Text(datos),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}