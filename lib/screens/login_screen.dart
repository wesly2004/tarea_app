import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/auth_service.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final eCtrl = TextEditingController();
  final pCtrl = TextEditingController();
  bool loading = false;

  @override Widget build(BuildContext context) {
    final session = Provider.of<Session>(context, listen:false);
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          TextField(controller: eCtrl, decoration: const InputDecoration(labelText:'Correo')),
          TextField(controller: pCtrl, decoration: const InputDecoration(labelText:'Contraseña'), obscureText: true),
          const SizedBox(height:12),
          ElevatedButton(
            onPressed: loading ? null : () async {
              setState(()=> loading=true);
              try {
                final ok = await session.login(eCtrl.text.trim(), pCtrl.text.trim());
                if (ok) {
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Login falló')));
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              } finally { setState(()=> loading=false); }
            },
            child: loading ? const CircularProgressIndicator() : const Text('Entrar'),
          )
        ]),
      ),
    );
  }
}
