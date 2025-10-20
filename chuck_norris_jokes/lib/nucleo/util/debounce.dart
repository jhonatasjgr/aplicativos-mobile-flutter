import 'dart:async';
import 'package:flutter/foundation.dart';

//classe para debug de funções que são chamadas com muita frequência
// serve para não sobrecarregar o app
class Debouncer {
  final int milissegundos;
  Timer? _timer;

  Debouncer({required this.milissegundos});

  void executar(VoidCallback acao) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milissegundos), acao);
  }

  void dispose() {
    _timer?.cancel();
  }
}
