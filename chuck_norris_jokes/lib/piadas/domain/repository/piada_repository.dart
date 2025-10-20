import '../entity/resultado_busca.dart';

// classe repository padrão spring
abstract class PiadaRepository {
  Future<ResultadoBusca> buscarPiadas(String termo);
}
