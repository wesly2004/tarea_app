import 'package:flutter/material.dart';
import '../models/area.dart';
import 'package:url_launcher/url_launcher.dart';

class AreaDetailScreen extends StatelessWidget {
  final Area area;
  const AreaDetailScreen({required this.area, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(area.nombre)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          if (area.imagen != null) Image.network(area.imagen!),
          const SizedBox(height: 8),
          Text(area.descripcion),
          const SizedBox(height: 12),
          Text('Categoría: ${area.categoria}'),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.map),
            label: const Text('Ver en Google Maps'),
            onPressed: () async {
              final url = 'https://www.google.com/maps/search/?api=1&query=${area.lat},${area.lng}';
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) await launchUrl(uri);
            },
          )
        ],
      ),
    );
  }
}
