// Importa el paquete principal de Flutter que contiene los widgets Material Desing.
import 'package:flutter/material.dart';
// Importa el pantalla Home a la que se navegara despues del login
import 'home_screen.dart';
// Definicion del widget loginscreen
// Es Statefullwidget porque la pantalla maneja estado (texto ingresado)
class LoginScreen extends StatefulWidget {
  // Constructor constante mejora el rendimiento
  const LoginScreen ({super.key});
// Crea el estado asociado a este widget
@override
State<LoginScreen> createState() => _LoginScreenState();
}
// Clase que maneja el estado de la pantalla Login
class _LoginScreenState extends State<LoginScreen> {
// Controlador para capturar el texto ingresado en el campo usuario
// El guion bajo (_) indica que es una variable privada
final TextEditingController _userController =TextEditingController();
// Controlador para capturar el texto ingresado en el campo contraseña
final TextEditingController _passwordController =TextEditingController();
// Metodo que valida las credenciales del usuario
void validarUsuario() {
  // Se comparan los valores ingresados con credenciales predefinidas
  if (_userController.text == 'User@gmail.com' &&
    _passwordController.text == 'abc123') {
      // Si las credenciales son correctas se navega a la pantalla Home
      Navigator.push(
        context, // contexto actual de la aplicacion
        MaterialPageRoute(
          // Se construye a la pantalla Home enviando el usuario como parametro
          builder: (context) => 
          Homescreen(usuario: _userController.text),
        )
      );
    } else {
      // Si las credenciales son incorrectas, se muestra un mensaje emergente
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Usuario o contraseña incorrectos'),
          ),
      );
    }
  }
  // Metodo build: construye la interfaz grafica en la pantalla
  @override
  Widget build(BuildContext context) {
    //scaffold proporciona la estructura basica de la pantalla
    return Scaffold(
      // Barra superior aplicacion
      appBar: AppBar(title: const Text('Ingreso')),
      // Cuerpo de la pantalla
      body: Center(
        //Contenedor que envuelve el formulario
        child: Container(
          // Ancho fijo del comentario 
          width: 320,
          // Espacio interno del contenedor
          padding: const EdgeInsets.all(20), 
          // Decoracion visual del contendor
          decoration: BoxDecoration(
            color: Colors.white, // Color de fondo
            borderRadius: BorderRadius.circular(12), //bloques redondeados
            boxShadow: const [
              BoxShadow(
                color: Colors.black12, // Sombra suave
                blurRadius: 10, // Difuminado de la sombra
                offset: Offset(0, 4), // Posición de la sombra
              ),
            ],
          ),
          // Columna para organizar los elementos verticalmente
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ajusta la altura del contenido
            children: [
              // Titulo del formulario
              const Text(
                'Inicio Sesion',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              //Espacio vertical
              const SizedBox(height: 20),
              // Campo de texto para usuario
              TextField(
                controller: _userController, // Asocia el controlador
                decoration: const InputDecoration(
                  labelText: 'Nombre de usuario',
                  border: OutlineInputBorder(),
                ),
              ),
              // Espacio vertical
              const SizedBox(height: 20),
              // Boton que ocupa todo el ancho del contenedor
              SizedBox(
                width: double.infinity,
                //boton elevado
                child: ElevatedButton(onPressed: validarUsuario,
                 child: const Text('Validar')
                 ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}