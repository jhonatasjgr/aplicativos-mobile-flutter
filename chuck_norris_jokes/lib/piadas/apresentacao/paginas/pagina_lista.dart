import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../nucleo/util/debounce.dart';
import '../provider/piada_provider.dart';
import '../widgets/item_lista.dart';
import '../widgets/widget_erro.dart';
import 'pagina_detalhe.dart';

class PaginaLista extends StatefulWidget {
  const PaginaLista({super.key});

  static const String rota = '/lista';

  @override
  State<PaginaLista> createState() => _PaginaListaState();
}

class _PaginaListaState extends State<PaginaLista> {
  final _controladorBusca = TextEditingController();
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _debouncer = Debouncer(milissegundos: 500);
  }

  @override
  void dispose() {
    _controladorBusca.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _buscar(BuildContext context, String termo) {
    _debouncer.executar(() {
      context.read<PiadaProvider>().buscar(termo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buscar Piadas"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              controller: _controladorBusca,
              decoration: InputDecoration(
                hintText: "Digite um termo (ex: 'dev', 'code')",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                filled: true,
              ),
              onChanged: (termo) => _buscar(context, termo),
            ),
          ),
        ),
      ),
      body: Consumer<PiadaProvider>(
        // provider para gerenciar estado
        builder: (contexto, provedor, filho) {
          switch (provedor.estado) {
            case EstadoBusca.carregando:
              return const Center(child: CircularProgressIndicator());

            case EstadoBusca.erro:
              return WidgetErro(
                mensagem: provedor.mensagemErro ?? "Erro desconhecido",
                aoTentarNovamente: provedor.tentarNovamente,
              );

            case EstadoBusca.inicial:
              return const Center(
                child: Text("Digite algo para buscar piadas."),
              );

            case EstadoBusca.sucesso:
              if (provedor.piadas.isEmpty) {
                return const Center(
                  child: Text("Nenhuma piada encontrada para este termo."),
                );
              }
              return RefreshIndicator(
                onRefresh: () async => _buscar(context, _controladorBusca.text),
                child: ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: provedor.piadas.length,
                  itemBuilder: (ctx, index) {
                    final piada = provedor.piadas[index];
                    return ItemLista(
                      piada: piada,
                      aoTocar: () {
                        // redirecionar para a pagina detalhe
                        Navigator.of(context).pushNamed(
                          PaginaDetalhe.rota,
                          arguments: piada,
                        );
                      },
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}
