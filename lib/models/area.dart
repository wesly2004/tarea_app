class Area {
  final int id;
  final String nombre;
  final String descripcion;
  final double lat;
  final double lng;
  final String? imagen;
  final String categoria;

  Area({required this.id, required this.nombre, required this.descripcion, required this.lat, required this.lng, this.imagen, required this.categoria});

  factory Area.fromJson(Map<String, dynamic> j) {
    double _toDouble(dynamic v) => v == null ? 0.0 : (v is double ? v : double.parse(v.toString()));
    return Area(
      id: j['id'] is int ? j['id'] : int.parse(j['id'].toString()),
      nombre: j['nombre'] ?? j['name'] ?? '',
      descripcion: j['descripcion'] ?? j['description'] ?? '',
      lat: _toDouble(j['lat'] ?? j['latitude'] ?? 0),
      lng: _toDouble(j['lng'] ?? j['longitude'] ?? j['lon'] ?? 0),
      imagen: j['imagen'] ?? j['image'],
      categoria: j['categoria'] ?? j['category'] ?? '',
    );
  }
}
