import '../../domain/entity/piada.dart';

class ModeloPiada extends Piada {
  const ModeloPiada({
    required super.id,
    required super.valor,
    required super.url,
    required super.iconeUrl,
  });

  factory ModeloPiada.fromJson(Map<String, dynamic> json) {
    return ModeloPiada(
      id: json['id'] ?? '',
      valor: json['value'] ?? 'Piada sem texto',
      url: json['url'] ?? '',
      iconeUrl: json['icon_url'] ?? '',
    );
  }
}
