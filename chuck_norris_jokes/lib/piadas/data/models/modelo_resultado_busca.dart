import '../../domain/entity/resultado_busca.dart';
import 'model_piada.dart';

class ModeloResultadoBusca extends ResultadoBusca {
  const ModeloResultadoBusca({
    required super.total,
    required super.piadas,
  });

  factory ModeloResultadoBusca.fromJson(Map<String, dynamic> json) {
    return ModeloResultadoBusca(
      total: json['total'] ?? 0,
      piadas: (json['result'] as List<dynamic>? ?? [])
          .map((item) => ModeloPiada.fromJson(item))
          .toList(),
    );
  }
}
