import '../../../nucleo/excecoes/excecoes_http.dart';
import '../../domain/entity/resultado_busca.dart';
import '../../domain/repository/piada_repository.dart';
import '../fontes_dados/piada_fonte_dados.dart';

// classe repository padrão spring
class RepositoryPiadaImpl implements PiadaRepository {
  final PiadaFonteDados fonteDados;

  RepositoryPiadaImpl({required this.fonteDados});

  @override
  Future<ResultadoBusca> buscarPiadas(String termo) async {
    try {
      final resultado = await fonteDados.buscarPiadas(termo);
      return resultado;
    } on ExcecaoHttp {
      rethrow;
    } catch (e) {
      throw ExcecaoGenerica(
          mensagem: "Erro ao processar dados: ${e.toString()}");
    }
  }
}
