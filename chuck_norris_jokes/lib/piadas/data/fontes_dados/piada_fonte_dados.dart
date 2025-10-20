import '../../../nucleo/rede/cliente_http.dart';
import '../models/modelo_resultado_busca.dart';

// serve para buscar as piadas que tenham o termo que quero a piada
abstract class PiadaFonteDados {
  Future<ModeloResultadoBusca> buscarPiadas(String termo);
}

class PiadaFonteDadosImpl implements PiadaFonteDados {
  final ClienteHttp cliente;

  PiadaFonteDadosImpl({required this.cliente});

  @override
  Future<ModeloResultadoBusca> buscarPiadas(String termo) async {
    final respostaJson =
        await cliente.get('/jokes/search', params: {'query': termo});
    return ModeloResultadoBusca.fromJson(respostaJson);
  }
}
