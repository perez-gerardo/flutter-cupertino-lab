import 'package:flutter/cupertino.dart';
import 'screens/login_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/register_screen.dart';
import 'screens/list_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const FlutterLabApp());
}

class FlutterLabApp extends StatelessWidget {
  const FlutterLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CupertinoApp: equivalente a MaterialApp pero con estética iOS
    return CupertinoApp(
      title: 'Laboratorio Cupertino',
      debugShowCheckedModeBanner: false,
      // Tema global Cupertino: color primario azul iOS
      theme: const CupertinoThemeData(
        primaryColor: CupertinoColors.activeBlue,
        brightness: Brightness.light,
        textTheme: CupertinoTextThemeData(
          primaryColor: CupertinoColors.activeBlue,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/menu': (context) => const MenuScreen(),
        '/register': (context) => const RegisterScreen(),
        '/list': (context) => const ListScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
