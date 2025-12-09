import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('DTC App', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF7B4BFF),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await auth.logout();
              // ignore: use_build_context_synchronously
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Encabezado
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Bienvenido 👋",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4A2EB0),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Seleccione una opción para comenzar",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black.withValues(alpha: 0.6),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Grid con tarjetas modernas
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 0.95,
                children: [
                  _menuCard(
                    context,
                    icon: Icons.camera_alt,
                    label: "Analizar",
                    onTap: () => Navigator.pushNamed(context, "/analysis"),
                  ),
                  _menuCard(
                    context,
                    icon: Icons.history,
                    label: "Historial",
                    onTap: () => Navigator.pushNamed(context, "/history"),
                  ),
                  _menuCard(
                    context,
                    icon: Icons.analytics_outlined,
                    label: "Estadísticas",
                    onTap: () => Navigator.pushNamed(context, "/statistics"),
                  ),
                  _menuCard(
                    context,
                    icon: Icons.settings,
                    label: "Configuración",
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Tarjeta moderna con bordes redondeados, sombra suave y animación
  Widget _menuCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              blurRadius: 12,
              color: const Color(0xFF7B4BFF).withValues(alpha: 0.18),
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: const Color(0xFF7B4BFF)),
            const SizedBox(height: 16),
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A2EB0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
