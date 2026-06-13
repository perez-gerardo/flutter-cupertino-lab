import 'package:flutter/cupertino.dart';
import '../models/person.dart';

/// ListScreen con widgets Cupertino.
/// Implementa ListView.builder, lista de modelos Persona y diseño de tarjetas estilo iOS.
class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inicialización de la lista de objetos Persona (POO)
    final List<Persona> listaPersonas = [
      Persona(
        nombre: 'Agustín',
        apellido: 'Pérez',
        fechaNacimiento: '15/05/2000',
        dni: '72345678',
        correo: 'agustin@mail.com',
      ),
      Persona(
        nombre: 'Gerardo',
        apellido: 'Pérez',
        fechaNacimiento: '11/08/2005',
        dni: '76713563',
        correo: 'gerardopz@mail.com',
      ),
      Persona(
        nombre: 'María',
        apellido: 'García',
        fechaNacimiento: '20/10/1998',
        dni: '12345678',
        correo: 'maria@mail.com',
      ),
    ];

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Listado de Personas'),
      ),
      child: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: listaPersonas.length,
          itemBuilder: (context, index) {
            final p = listaPersonas[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: CupertinoColors.systemBackground,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: CupertinoColors.systemGrey.withOpacity(0.12),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    // Avatar estilo iOS
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: CupertinoColors.extraLightBackgroundGray,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        p.nombre[0],
                        style: const TextStyle(
                          color: CupertinoColors.activeBlue,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    // Título y Subtítulo
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${p.nombre} ${p.apellido}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: CupertinoColors.label,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'DNI: ${p.dni}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: CupertinoColors.secondaryLabel,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Flecha derecha estilo iOS
                    const Icon(
                      CupertinoIcons.chevron_forward,
                      color: CupertinoColors.systemGrey3,
                      size: 18,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
