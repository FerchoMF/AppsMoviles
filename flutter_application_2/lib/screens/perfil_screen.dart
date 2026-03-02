import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../widgets/profile_card.dart';
import 'registro_screen.dart';

class PerfilScreen extends StatelessWidget {
  final Usuario usuario;

  const PerfilScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de Usuario'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ProfileCard(usuario: usuario),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RegistroScreen()),
                );
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Registrar nuevo usuario'),
            ),
          ],
        ),
      ),
    );
  }
}