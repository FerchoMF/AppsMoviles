import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'models/usuario.dart';
import 'screens/perfil_screen.dart';
import 'screens/registro_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini App Usuario',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeBootstrap(),
    );
  }
}

class HomeBootstrap extends StatelessWidget {
  const HomeBootstrap({super.key});

  Future<Usuario?> _loadLastUser() {
    return DatabaseHelper.instance.getLastUsuario();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Usuario?>(
      future: _loadLastUser(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final usuario = snapshot.data;

        // Si NO hay usuario guardado -> Registro
        if (usuario == null) {
          return const RegistroScreen();
        }

        // Si hay usuario -> Perfil
        return PerfilScreen(usuario: usuario);
      },
    );
  }
}