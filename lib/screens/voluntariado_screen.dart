import 'package:flutter/material.dart';
import '../core/api_client.dart';

class VoluntariadoScreen extends StatefulWidget {
  const VoluntariadoScreen({super.key});
  @override State<VoluntariadoScreen> createState() => _VoluntariadoScreenState();
}

class _VoluntariadoScreenState extends State<VoluntariadoScreen> {
  final _form = GlobalKey<FormState>();
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final telCtrl = TextEditingController();
  bool sending = false;

  Future<void> submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => sending=true);
    try {
      final dio = ApiClient().dio;
      final body = {
        'cedula': cedulaCtrl.text.trim(),
        'nombre': nombreCtrl.text.trim(),
        'email': emailCtrl.text.trim(),
        'password': passCtrl.text,
        'telefono': telCtrl.text.trim(),
      };
      await dio.post('/voluntariado/solicitar', data: body);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Solicitud enviada')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally { setState(() => sending=false); }
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voluntariado')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _form,
          child: ListView(
            children: [
              TextFormField(controller: cedulaCtrl, decoration: const InputDecoration(labelText: 'Cédula'), validator: (v)=> v==null||v.isEmpty? 'Requerido':null),
              TextFormField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre y Apellido'), validator: (v)=> v==null||v.isEmpty? 'Requerido':null),
              TextFormField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Correo'), validator: (v)=> v==null||!v.contains('@')? 'Email inválido':null),
              TextFormField(controller: passCtrl, decoration: const InputDecoration(labelText: 'Contraseña'), obscureText: true, validator: (v)=> v==null||v.length<6? 'Mínimo 6 caracteres':null),
              TextFormField(controller: telCtrl, decoration: const InputDecoration(labelText: 'Teléfono'), validator: (v)=> v==null||v.isEmpty? 'Requerido':null),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: sending?null:submit, child: sending? const CircularProgressIndicator(): const Text('Enviar')),
            ],
          ),
        ),
      ),
    );
  }
}
