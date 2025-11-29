class Aula {
  final String codigo;
  final String nombre;
  final String sector;
  final String aula;
  final String sede;

  Aula({
    required this.codigo,
    required this.nombre,
    required this.sector,
    required this.aula,
    required this.sede,
  });

  factory Aula.fromJson(Map<String, dynamic> json) {
    return Aula(
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      sector: json['sector'] as String,
      aula: json['aula'] as String,
      sede: json['sede'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'codigo': codigo,
      'nombre': nombre,
      'sector': sector,
      'aula': aula,
      'sede': sede,
    };
  }

  bool matchesSearch(String query) {
    final lowerQuery = query.toLowerCase();
    return codigo.toLowerCase().contains(lowerQuery) ||
        nombre.toLowerCase().contains(lowerQuery) ||
        sector.toLowerCase().contains(lowerQuery) ||
        aula.toLowerCase().contains(lowerQuery) ||
        sede.toLowerCase().contains(lowerQuery);
  }
}
