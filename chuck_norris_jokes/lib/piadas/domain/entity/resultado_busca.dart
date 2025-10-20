import 'package:flutter/foundation.dart' show immutable;
import 'piada.dart';

// immutable significa que a classe não pode ser alterada após sua criação
// classe final no java
@immutable
class ResultadoBusca {
  final int total;
  final List<Piada> piadas;

  const ResultadoBusca({
    required this.total,
    required this.piadas,
  });
}
