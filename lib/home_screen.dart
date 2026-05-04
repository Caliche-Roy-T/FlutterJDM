import 'package:flutter/material.dart';
import 'registro_screen.dart';

class Homescreen extends StatelessWidget {
  // Recibe el usuario desde la pantalla login
  final String usuario;
  const Homescreen({super.key, required this.usuario});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo negro en toda la pantalla
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black, //AppBar negro
        elevation: 0,
        title: const Text(
          'Inicio',
          style: TextStyle(color: Colors.white),
        ),
        //Usuario en la esquina superior derecha
        actions: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Text(
                usuario,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ), 
            ),
          ),
        ],
      ),

      body: Center(
        child: Text(
          'Bienvenido',
          style: const TextStyle(
            fontFamily: 'Arial', //Fuente
            fontSize: 24, // Tamaño Letra
            color: Colors.yellow,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),

      //Boton Salir
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        child: const Text(
          'Salir',
          style: TextStyle(color: Colors.black),
        ),
        onPressed: () {
          // Regresa a la panatalla de registro
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const RegistroScreen(),
            ),
            (route) => false,
          );
        },
      ),
    );
  }
}