// lib/piadas/apresentacao/widgets/item_lista.dart
import 'package:flutter/material.dart';
import '../../domain/entity/piada.dart'; // Import atualizado

// Nome da classe atualizado
class ItemLista extends StatelessWidget {
  final Piada piada;
  final VoidCallback aoTocar;

  const ItemLista({
    super.key,
    required this.piada,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        piada.iconeUrl,
        width: 40,
        height: 40,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.sentiment_very_dissatisfied),
      ),
      title: Text(
        piada.valor,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text('ID: ${piada.id}'),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: aoTocar,
    );
  }
}
