import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/auth_service.dart';
import 'screens/home_screen.dart';
import 'screens/servicios_screen.dart';
import 'screens/areas_screen.dart';
import 'screens/login_screen.dart';

void main() => runApp(const MyApp());

class Session extends ChangeNotifier {
  final AuthService auth = AuthService();
  bool _logged = false;
  bool get logged => _logged;
  Future<void> check() async {
    final t = await auth.token();
    _logged = t != null;
    notifyListeners();
  }
  Future<bool> login(String email, String pass) async {
    final ok = await auth.login(email, pass);
    if (ok) { _logged = true; notifyListeners(); }
    return ok;
  }
  Future<void> logout() async { await auth.logout(); _logged = false; notifyListeners(); }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Session()..check(),
      child: MaterialApp(
        title: 'Medio Ambiente RD',
        theme: ThemeData(primarySwatch: Colors.green),
        initialRoute: '/',
        routes: {
          '/': (_) => const HomeScreen(),
          '/servicios': (_) => const ServiciosScreen(),
          '/areas': (_) => const AreasScreen(),
          '/login': (_) => const LoginScreen(),
        },
      ),
    );
  }
}
