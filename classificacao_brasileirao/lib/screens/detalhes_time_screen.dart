import 'package:flutter/material.dart';
import '../models/time_model.dart';

class DetalhesTimeScreen extends StatelessWidget {
  const DetalhesTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final time = ModalRoute.of(context)!.settings.arguments as Time;

    return Scaffold(
      // estrutura básica da tela (nav bar, corpo, footer)
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(time),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStatsCard(context, time),
                    const SizedBox(height: 24),
                    _buildTitlesCard(context, time),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(Time time) {
    return SliverAppBar(
      expandedHeight: 250.0,
      pinned: true,
      floating: true,
      backgroundColor: Colors.green[800],
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          time.nome,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Hero(
          tag: time.id, //  mesma tag da HomeScreen
          child: Padding(
            padding: const EdgeInsets.all(48.0),
            child: Image.asset(
              time.escudo,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.shield,
                  size: 150,
                  color: Colors.white70,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context, Time time) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Desempenho na Temporada',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              mainAxisSpacing: 16,
              crossAxisSpacing: 8,
              children: [
                _StatItem(
                  icon: Icons.star_border,
                  label: 'Pontos',
                  value: time.pontos.toString(),
                ),
                _StatItem(
                  icon: Icons.play_circle_outline,
                  label: 'Jogos',
                  value: time.jogos.toString(),
                ),
                _StatItem(
                  icon: Icons.emoji_events_outlined,
                  label: 'Vitórias',
                  value: time.vitorias.toString(),
                ),
                _StatItem(
                  icon: Icons.handshake_outlined,
                  label: 'Empates',
                  value: time.empates.toString(),
                ),
                _StatItem(
                  icon: Icons.thumb_down_alt_outlined,
                  label: 'Derrotas',
                  value: time.derrotas.toString(),
                ),
                _StatItem(
                  icon: Icons.sports_soccer_outlined,
                  label: 'SG',
                  value: time.saldoDeGols.toString(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitlesCard(BuildContext context, Time time) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Títulos Brasileiros (${time.titulos.length})',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            if (time.titulos.isEmpty)
              const Text('Nenhum título brasileiro registrado.')
            else
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: time.titulos.map((ano) {
                  return Chip(
                    label: Text(
                      ano.toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: Colors.green.withOpacity(
                      0.2,
                    ), // transparente
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}

// depois mudar para widget separado
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.green, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }
}
