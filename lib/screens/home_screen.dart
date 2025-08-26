import 'package:flutter/material.dart';
import '../widgets/slider_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Ministerio Medio Ambiente')),
            ListTile(title: const Text('Inicio'), onTap: ()=> Navigator.pushReplacementNamed(context, '/')),
            ListTile(title: const Text('Servicios'), onTap: ()=> Navigator.pushNamed(context, '/servicios')),
            ListTile(title: const Text('Áreas Protegidas'), onTap: ()=> Navigator.pushNamed(context, '/areas')),
            ListTile(title: const Text('Iniciar sesión'), onTap: ()=> Navigator.pushNamed(context, '/login')),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          SliderWidget(),
          SizedBox(height: 16),
          Text('Noticias Recientes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          // Aquí irá la lista de noticias
        ],
      ),
    );
  }
}
