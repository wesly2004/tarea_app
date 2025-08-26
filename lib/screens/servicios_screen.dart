import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../models/servicio.dart';

class ServiciosScreen extends StatefulWidget {
  const ServiciosScreen({super.key});
  @override
  State<ServiciosScreen> createState() => _ServiciosScreenState();
}

class _ServiciosScreenState extends State<ServiciosScreen> {
  bool loading = true;
  List<Servicio> servicios = [];
  String? error;

  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    try {
      setState(() { loading=true; error=null; });
      final dio = ApiClient().dio;
      final r = await dio.get('/servicios');
      final data = r.data is List ? r.data as List : (r.data['data'] ?? []) as List;
      servicios = data.map((e) => Servicio.fromJson(e)).toList();
    } catch (e) {
      error = 'Error al cargar servicios: $e';
    } finally {
      setState(() { loading=false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Servicios')),
      body: loading ? const Center(child: CircularProgressIndicator())
          : error != null ? Center(child: Text(error!))
          : RefreshIndicator(
        onRefresh: fetch,
        child: ListView.builder(
            itemCount: servicios.length,
            itemBuilder: (c,i){
              final s = servicios[i];
              return ListTile(title: Text(s.titulo), subtitle: Text(s.descripcion));
            }
        ),
      ),
    );
  }
}
