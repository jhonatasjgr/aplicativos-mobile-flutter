import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/time_model.dart';

class TimesRepository {
  Future<List<Time>> getAllTimes() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/data/times.json',
      );
      final data = await json.decode(response);

      // pega o dado do time e converte para o tipo model
      List<Time> times = (data['times'] as List)
          .map((timeJson) => Time.fromJson(timeJson))
          .toList();

      // ordena os times por pontuação (desc)
      times.sort((a, b) => b.pontos.compareTo(a.pontos));

      return times;
    } catch (e) {
      // exceção erro processar json
      throw Exception('Erro ao carregar os dados dos times: $e');
    }
  }
}
