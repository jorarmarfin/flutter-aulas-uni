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

  /// Normaliza el texto removiendo acentos y convirtiéndolo a minúsculas
  static String _normalizeText(String text) {
    const withAccents = 'áéíóúàèìòùäëïöüâêîôûãõñÁÉÍÓÚÀÈÌÒÙÄËÏÖÜÂÊÎÔÛÃÕÑ';
    const withoutAccents = 'aeiouaeiouaeiouaeiouaonAEIOUAEIOUAEIOUAEIOUAON';

    String normalized = text.toLowerCase();

    for (int i = 0; i < withAccents.length; i++) {
      normalized = normalized.replaceAll(withAccents[i], withoutAccents[i]);
    }

    return normalized;
  }

  bool matchesSearch(String query) {
    final normalizedQuery = _normalizeText(query);
    return _normalizeText(codigo).contains(normalizedQuery) ||
        _normalizeText(nombre).contains(normalizedQuery) ||
        _normalizeText(sector).contains(normalizedQuery) ||
        _normalizeText(aula).contains(normalizedQuery) ||
        _normalizeText(sede).contains(normalizedQuery);
  }
}
