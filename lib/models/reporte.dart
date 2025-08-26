class ReporteReq {
  final String titulo;
  final String descripcion;
  final String fotoBase64;
  final double latitud;
  final double longitud;

  ReporteReq({required this.titulo, required this.descripcion, required this.fotoBase64, required this.latitud, required this.longitud});

  Map<String, dynamic> toJson() => {
    'titulo': titulo,
    'descripcion': descripcion,
    'foto': fotoBase64,
    'latitud': latitud,
    'longitud': longitud,
  };
}
