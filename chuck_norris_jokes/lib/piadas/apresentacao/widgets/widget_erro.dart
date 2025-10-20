// lib/piadas/apresentacao/widgets/widget_erro.dart
import 'package:flutter/material.dart';

class WidgetErro extends StatelessWidget {
  final String mensagem;
  final VoidCallback aoTentarNovamente;

  const WidgetErro({
    super.key,
    required this.mensagem,
    required this.aoTentarNovamente,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline,
                color: Theme.of(context).colorScheme.error, size: 50),
            const SizedBox(height: 16),
            Text(
              'Oops! Algo deu errado.',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              mensagem,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text("Tentar Novamente"),
              onPressed: aoTentarNovamente,
            )
          ],
        ),
      ),
    );
  }
}
