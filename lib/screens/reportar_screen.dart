import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import '../models/reporte.dart';
import '../core/api_client.dart';

class ReportarScreen extends StatefulWidget {
  const ReportarScreen({super.key});
  @override State<ReportarScreen> createState() => _ReportarScreenState();
}

class _ReportarScreenState extends State<ReportarScreen> {
  final tTitulo = TextEditingController();
  final tDesc = TextEditingController();
  String? base64Image;
  double? lat, lng;
  bool sending=false;

  Future<void> pickImage() async {
    final p = ImagePicker();
    final file = await p.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (file != null) {
      final bytes = await file.readAsBytes();
      base64Image = base64Encode(bytes);
      setState(() {});
    }
  }

  Future<void> getLocation() async {
    final pos = await Geolocator.getCurrentPosition();
    lat = pos.latitude; lng = pos.longitude;
    setState(() {});
  }

  Future<void> submit() async {
    if (tTitulo.text.isEmpty || tDesc.text.isEmpty || base64Image==null || lat==null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Complete todos los campos y la ubicación')));
      return;
    }
    setState(()=> sending=true);
    try {
      final req = ReporteReq(titulo: tTitulo.text, descripcion: tDesc.text, fotoBase64: base64Image!, latitud: lat!, longitud: lng!);
      final dio = ApiClient(withAuth: true).dio;
      await dio.post('/reportes', data: req.toJson());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reporte enviado')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally { setState(()=> sending=false); }
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reportar Daño')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            TextField(controller: tTitulo, decoration: const InputDecoration(labelText:'Título')),
            TextField(controller: tDesc, decoration: const InputDecoration(labelText:'Descripción'), maxLines: 4),
            const SizedBox(height:8),
            Row(children: [
              ElevatedButton.icon(onPressed: pickImage, icon: const Icon(Icons.camera_alt), label: const Text('Foto')),
              const SizedBox(width:8),
              ElevatedButton.icon(onPressed: getLocation, icon: const Icon(Icons.my_location), label: const Text('Mi ubicación')),
            ]),
            if (base64Image!=null) Padding(padding: const EdgeInsets.symmetric(vertical:8), child: Image.memory(base64Decode(base64Image!))),
            if (lat!=null) Text('Ubicación: $lat, $lng'),
            const SizedBox(height:12),
            ElevatedButton(onPressed: sending?null:submit, child: sending? const CircularProgressIndicator() : const Text('Enviar Reporte')),
          ],
        ),
      ),
    );
  }
}
