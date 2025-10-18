import 'package:flutter/material.dart';
import '../models/time_model.dart';
import '../repositories/times_repository.dart';

enum AppState { idle, loading, success, error }

class TimesProvider extends ChangeNotifier {
  final TimesRepository _repository;

  TimesProvider(this._repository);

  List<Time> _todosOsTimes = [];
  List<Time> _timesFiltrados = [];
  AppState _state = AppState.idle;
  String _errorMessage = '';

  // getters públicos para acessar o estado
  List<Time> get times => _timesFiltrados;
  AppState get state => _state;
  String get errorMessage => _errorMessage;

  // carrega os dados do repositório local
  Future<void> fetchTimes() async {
    _state = AppState.loading;
    notifyListeners();

    try {
      _todosOsTimes = await _repository.getAllTimes();
      _timesFiltrados = _todosOsTimes;
      _state = AppState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = AppState.error;
    }
    notifyListeners();
  }

  // filtra os times com base na busca do usuário
  void filtrarTimes(String query) {
    if (query.isEmpty) {
      _timesFiltrados = _todosOsTimes;
    } else {
      _timesFiltrados = _todosOsTimes
          .where(
            (time) => time.nome.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    notifyListeners();
  }
}
