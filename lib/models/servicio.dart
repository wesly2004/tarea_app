class Servicio {
  final int id;
  final String titulo;
  final String descripcion;

  Servicio({required this.id, required this.titulo, required this.descripcion});

  factory Servicio.fromJson(Map<String,dynamic> j){
    return Servicio(
      id: j['id'] is int ? j['id'] : int.parse(j['id'].toString()),
      titulo: j['titulo'] ?? j['title'] ?? '',
      descripcion: j['descripcion'] ?? j['description'] ?? '',
    );
  }
}
