import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Registrar Voluntario',
        'icon': Icons.person_add,
        'route': '/registerVoluntario',
        'color': Colors.blueAccent
      },
      {
        'title': 'Ver Voluntarios',
        'icon': Icons.list_alt,
        'route': '/verVoluntarios',
        'color': Colors.green
      },
      {
        'title': 'Editar Perfil',
        'icon': Icons.edit,
        'route': '/editarPerfil',
        'color': Colors.orange
      },
      {
        'title': 'Ajustes',
        'icon': Icons.settings,
        'route': '/ajustes',
        'color': Colors.purple
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ONG Voluntarios'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return AnimatedCard(
              color: item['color'],
              icon: item['icon'],
              title: item['title'],
              onTap: () {
                Navigator.pushNamed(context, item['route']);
              },
            );
          },
        ),
      ),
    );
  }
}

class AnimatedCard extends StatefulWidget {
  final Color color;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const AnimatedCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: _isPressed
              ? []
              : [
                  BoxShadow(
                    color: Colors.black26,
                    offset: const Offset(0, 6),
                    blurRadius: 10,
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.icon,
              size: 50,
              color: Colors.white,
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
