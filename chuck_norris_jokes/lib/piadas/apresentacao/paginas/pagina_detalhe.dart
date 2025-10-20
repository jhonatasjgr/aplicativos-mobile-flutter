import 'package:flutter/material.dart';
import '../../domain/entity/piada.dart';

class PaginaDetalhe extends StatelessWidget {
  const PaginaDetalhe({super.key});

  static const String rota = '/detalhe';

  @override
  Widget build(BuildContext context) {
    final piada = ModalRoute.of(context)!.settings.arguments as Piada;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalhe da Piada"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                piada.iconeUrl,
                height: 100,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              piada.valor,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text("ID da Piada:", style: Theme.of(context).textTheme.titleSmall),
            Text(piada.id),
            const SizedBox(height: 16),
            Text("Link da API:", style: Theme.of(context).textTheme.titleSmall),
            Text(piada.url),
          ],
        ),
      ),
    );
  }
}
