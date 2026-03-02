import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/usuario.dart';
import 'perfil_screen.dart';
import 'registro_screen.dart';

class LauncherScreen extends StatelessWidget {
  const LauncherScreen({super.key});

  Future<Usuario?> _loadLastUser() {
    return DatabaseHelper.instance.getLastUsuario();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Usuario?>(
      future: _loadLastUser(),
      builder: (context, snapshot) {
        // Loading simple
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Si hay usuario -> Perfil, si no -> Registro
        final usuario = snapshot.data;
        if (usuario != null) {
          return PerfilScreen(usuario: usuario);
        }
        return const RegistroScreen();
      },
    );
  }
}