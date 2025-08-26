import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../models/area.dart';
import 'area_detail_screen.dart';
import 'map_areas_screen.dart';

class AreasScreen extends StatefulWidget {
  const AreasScreen({super.key});
  @override
  State<AreasScreen> createState() => _AreasScreenState();
}

class _AreasScreenState extends State<AreasScreen> {
  List<Area> areas = [];
  bool loading = true;
  String? error;

  @override
  void initState() { super.initState(); fetch(); }

  Future<void> fetch() async {
    try {
      setState(() { loading = true; error = null;});
      final r = await ApiClient().dio.get('/areas-protegidas');
      final data = (r.data is List) ? r.data as List : (r.data['data'] ?? []) as List;
      areas = data.map((e) => Area.fromJson(e)).toList();
    } catch (e) { error = 'Error: $e'; } finally { setState(() { loading=false; }); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Áreas Protegidas')),
      body: loading ? const Center(child: CircularProgressIndicator())
          : error != null ? Center(child: Text(error!))
          : ListView.builder(
          itemCount: areas.length,
          itemBuilder: (c,i) {
            final a = areas[i];
            return ListTile(
              leading: a.imagen != null ? Image.network(a.imagen!, width:60, fit:BoxFit.cover) : null,
              title: Text(a.nombre),
              subtitle: Text(a.categoria),
              onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_) => AreaDetailScreen(area: a))),
            );
          }
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Ver en mapa'),
        icon: const Icon(Icons.map),
        onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_) => MapAreasScreen(areas: areas))),
      ),
    );
  }
}
