import 'package:flutter/cupertino.dart';

/// MenuScreen con widgets Cupertino
/// Usa CupertinoNavigationBar (barra superior iOS) y GestureDetector
/// con contenedores estilo tarjeta (equivalente a Cards de Material)
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // CupertinoNavigationBar: equivalente a AppBar en Material
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menú Principal'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          // GridView para organizar las tarjetas en cuadrícula (igual que la versión Material)
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              _buildMenuCard(
                context,
                'Registrar',
                CupertinoIcons.person_add,
                CupertinoColors.activeBlue,
                '/register',
              ),
              _buildMenuCard(
                context,
                'Listado',
                CupertinoIcons.list_bullet,
                CupertinoColors.activeGreen,
                '/list',
              ),
              _buildMenuCard(
                context,
                'Perfil',
                CupertinoIcons.person_circle,
                const Color(0xFFFF9500), // naranja iOS
                '/profile',
              ),
              _buildMenuCard(
                context,
                'Cerrar Sesión',
                CupertinoIcons.square_arrow_right,
                CupertinoColors.destructiveRed,
                '/',
                isLogout: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Tarjeta de menú estilo iOS
  /// Equivalente al Card + InkWell de Material Design
  Widget _buildMenuCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String route, {
    bool isLogout = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isLogout) {
          Navigator.pushReplacementNamed(context, route);
        } else {
          Navigator.pushNamed(context, route);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          // Color de fondo estilo iOS (blanco con sombra suave)
          color: CupertinoColors.systemBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.systemGrey.withOpacity(0.18),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.label,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
