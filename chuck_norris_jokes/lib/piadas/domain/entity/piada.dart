import 'package:flutter/foundation.dart' show immutable;

// immutable significa que a classe não pode ser alterada após sua criação
// classe final no java
@immutable
class Piada {
  final String id;
  final String valor;
  final String url;
  final String iconeUrl;

  const Piada({
    required this.id,
    required this.valor,
    required this.url,
    required this.iconeUrl,
  });
}
