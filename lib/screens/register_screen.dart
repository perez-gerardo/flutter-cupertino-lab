import 'package:flutter/cupertino.dart';

/// RegisterScreen con widgets Cupertino
/// Usa CupertinoTextField para los campos de formulario
/// y CupertinoButton para el botón de guardar
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // CupertinoNavigationBar con botón de retroceso automático (estilo iOS)
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Persona'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              // Campos del formulario usando CupertinoTextField
              _CupertinoFormField(
                label: 'Nombre',
                placeholder: 'Ingresa tu nombre',
                icon: CupertinoIcons.person,
              ),
              _CupertinoFormField(
                label: 'Apellido',
                placeholder: 'Ingresa tu apellido',
                icon: CupertinoIcons.person,
              ),
              _CupertinoFormField(
                label: 'Fecha de Nacimiento',
                placeholder: 'dd/mm/aaaa',
                icon: CupertinoIcons.calendar,
              ),
              _CupertinoFormField(
                label: 'DNI / Identificación',
                placeholder: 'Ingresa tu DNI',
                icon: CupertinoIcons.creditcard,
                keyboardType: TextInputType.number,
              ),
              _CupertinoFormField(
                label: 'Correo Electrónico',
                placeholder: 'correo@ejemplo.com',
                icon: CupertinoIcons.mail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 30),
              // CupertinoButton.filled: equivalente a ElevatedButton
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'GUARDAR REGISTRO',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget reutilizable para campos de formulario Cupertino
/// Equivalente al _RegisterField de Material con TextField
class _CupertinoFormField extends StatelessWidget {
  final String label;
  final String placeholder;
  final IconData icon;
  final TextInputType keyboardType;

  const _CupertinoFormField({
    required this.label,
    required this.placeholder,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Etiqueta del campo (Label)
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 4),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: CupertinoColors.systemGrey,
              ),
            ),
          ),
          // CupertinoTextField: campo de entrada estilo iOS
          CupertinoTextField(
            placeholder: placeholder,
            keyboardType: keyboardType,
            prefix: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Icon(icon, color: CupertinoColors.systemGrey, size: 20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            decoration: BoxDecoration(
              color: CupertinoColors.systemGrey6,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }
}
