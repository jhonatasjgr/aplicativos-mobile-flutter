// lib/piadas/apresentacao/provider/piada_provider.dart
import 'package:flutter/material.dart';
import '../../../nucleo/excecoes/excecoes_http.dart';
import '../../domain/entity/piada.dart';
import '../../domain/repository/piada_repository.dart'; // Import atualizado

enum EstadoBusca { inicial, carregando, sucesso, erro }

// Nome da classe atualizado para PiadaProvider
class PiadaProvider extends ChangeNotifier {
  // Dependência atualizada: agora usa o Repositório diretamente
  final PiadaRepository _piadaRepository;

  PiadaProvider({required PiadaRepository piadaRepository})
      : _piadaRepository = piadaRepository;

  EstadoBusca _estado = EstadoBusca.inicial;
  EstadoBusca get estado => _estado;

  List<Piada> _piadas = [];
  List<Piada> get piadas => _piadas;

  String? _mensagemErro;
  String? get mensagemErro => _mensagemErro;

  String _ultimoTermoBuscado = "";

  Future<void> buscar(String termo) async {
    // Lógica do Caso de Uso (validação) movida para cá
    if (termo.isEmpty) {
      _estado = EstadoBusca.inicial;
      _piadas = [];
      notifyListeners();
      return;
    }

    _ultimoTermoBuscado = termo;
    _estado = EstadoBusca.carregando;
    notifyListeners();

    try {
      // Chama o repositório diretamente
      final resultado = await _piadaRepository.buscarPiadas(termo);
      _piadas = resultado.piadas;
      _estado = EstadoBusca.sucesso;
    } on ExcecaoHttp catch (e) {
      _mensagemErro = e.mensagem;
      _estado = EstadoBusca.erro;
    } catch (e) {
      _mensagemErro = "Um erro desconhecido ocorreu.";
      _estado = EstadoBusca.erro;
    }

    notifyListeners();
  }

  void tentarNovamente() {
    if (_ultimoTermoBuscado.isNotEmpty) {
      buscar(_ultimoTermoBuscado);
    }
  }
}
