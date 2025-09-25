// lib/screens/about_screen.dart
import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de la ONG')),
      drawer: const AppDrawer(currentRoute: '/about'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.volunteer_activism,
                size: 100, color: Colors.teal),
            const SizedBox(height: 20),
            const Text(
              'Nuestra misión',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 10),
            const Text(
              'Somos una ONG dedicada a apoyar causas sociales y a conectar voluntarios con proyectos comunitarios. '
              'Promovemos el bienestar, la solidaridad y el cambio positivo en la sociedad.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Visión',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ser un referente en voluntariado social y generar un impacto real en la vida de las personas.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.web),
              label: const Text('Visítanos en la web'),
              onPressed: () {
                // aquí podrías integrar url_launcher
              },
            )
          ],
        ),
      ),
    );
  }
}
