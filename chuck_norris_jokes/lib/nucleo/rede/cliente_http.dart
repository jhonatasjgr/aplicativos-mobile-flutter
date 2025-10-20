import 'dart:convert'; // para codificação/decodificação JSON
import 'package:http/http.dart' as http; // para requisições HTTP
import '../excecoes/excecoes_http.dart';

class ClienteHttp {
  final String baseUrl = "https://api.chucknorris.io";
  final http.Client _cliente;

  ClienteHttp({http.Client? cliente}) : _cliente = cliente ?? http.Client();

  Future<Map<String, dynamic>> get(String endpoint,
      {Map<String, String>? params}) async {
    final uri = Uri.parse('$baseUrl$endpoint').replace(queryParameters: params);

    try {
      final resposta = await _cliente.get(uri, headers: {
        'Accept': 'application/json'
      }).timeout(const Duration(seconds: 10));

      return _tratarResposta(resposta);
    } catch (e) {
      throw ExcecaoGenerica(
          mensagem:
              "Não foi possível conectar ao servidor. Verifique sua conexão.");
    }
  }

  Map<String, dynamic> _tratarResposta(http.Response resposta) {
    switch (resposta.statusCode) {
      case 200: // ok
        return json.decode(resposta.body);
      case 404: // not found
        throw ExcecaoNaoEncontrado();
      case 500: // internal server error
        throw ExcecaoServidor();
      default:
        throw ExcecaoGenerica(
            mensagem: "Erro ${resposta.statusCode}",
            statusCode: resposta.statusCode);
    }
  }
}
