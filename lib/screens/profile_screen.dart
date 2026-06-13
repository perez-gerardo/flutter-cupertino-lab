import 'package:flutter/cupertino.dart';

/// ProfileScreen con widgets Cupertino.
/// Muestra los detalles de perfil del usuario logueado en base al diseño iOS.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Avatar circular con CupertinoIcons
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: CupertinoColors.activeBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.person_fill,
                  size: 80,
                  color: CupertinoColors.white,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Gerardo David Pérez',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.label,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Estudiante de Ingeniería',
                style: TextStyle(
                  fontSize: 16,
                  color: CupertinoColors.secondaryLabel,
                ),
              ),
              const SizedBox(height: 30),
              // Línea divisoria estilo iOS
              Container(
                height: 1,
                color: CupertinoColors.separator,
              ),
              _buildProfileTile(CupertinoIcons.person, 'Nombre Completo', 'Gerardo David Pérez'),
              _buildProfileTile(CupertinoIcons.calendar, 'Fecha de Nacimiento', '11 de Agosto, 2005'),
              _buildProfileTile(CupertinoIcons.mail, 'Correo', 'gerardo@gmail.com'),
              const Spacer(),
              // Botón de Cerrar Sesión estilo Cupertino
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                child: SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: CupertinoColors.destructiveRed,
                    borderRadius: BorderRadius.circular(12),
                    onPressed: () => Navigator.pushReplacementNamed(context, '/'),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.square_arrow_right, color: CupertinoColors.white),
                        SizedBox(width: 8),
                        Text(
                          'CERRAR SESIÓN',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: CupertinoColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile(IconData icon, String title, String value) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: CupertinoColors.separator,
            width: 0.5,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          Icon(icon, color: CupertinoColors.activeBlue, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: CupertinoColors.secondaryLabel,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: CupertinoColors.label,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
