class ExcecaoHttp implements Exception {
  final String mensagem;
  final int? statusCode;

  ExcecaoHttp({required this.mensagem, this.statusCode});

  @override
  String toString() => 'ExcecaoHttp: $mensagem (Status: $statusCode)';
}

class ExcecaoServidor extends ExcecaoHttp {
  ExcecaoServidor({String mensagem = "Erro interno do servidor"})
      : super(mensagem: mensagem, statusCode: 500);
}

class ExcecaoNaoEncontrado extends ExcecaoHttp {
  ExcecaoNaoEncontrado({String mensagem = "Recurso não encontrado"})
      : super(mensagem: mensagem, statusCode: 404);
}

class ExcecaoGenerica extends ExcecaoHttp {
  ExcecaoGenerica({
    String mensagem = "Ocorreu um erro inesperado",
    int? statusCode,
  }) : super(mensagem: mensagem, statusCode: statusCode);
}
