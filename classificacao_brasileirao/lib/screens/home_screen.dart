import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/times_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TimesProvider>(context, listen: false).fetchTimes();
    });
  }

  Color _getZoneColor(int position) {
    if (position <= 4) return Colors.blue.withOpacity(0.2); // liberta
    if (position <= 6) return Colors.cyan.withOpacity(0.2); // pré-liberta
    if (position <= 12) return Colors.green.withOpacity(0.2); // sulamericana
    if (position > 16) return Colors.red.withOpacity(0.2); // rebaixamento
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final timesProvider = Provider.of<TimesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabela Brasileirão'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar por time',
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                timesProvider.filtrarTimes(value);
              },
            ),
          ),
          _buildBody(timesProvider),
        ],
      ),
    );
  }

  Widget _buildBody(TimesProvider provider) {
    switch (provider.state) {
      case AppState.loading:
        return const Expanded(
          child: Center(child: CircularProgressIndicator()),
        );
      case AppState.error:
        return Expanded(child: Center(child: Text(provider.errorMessage)));
      case AppState.success:
        return Expanded(
          child: RefreshIndicator(
            onRefresh: () => provider.fetchTimes(),
            child: ListView.builder(
              itemCount: provider.times.length,
              itemBuilder: (context, index) {
                final time = provider.times[index];
                final position = index + 1;
                return Card(
                  color: _getZoneColor(position),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$position',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // só vai aarecer se a imagem não carregar
                        Image.asset(
                          time.escudo,
                          width: 40,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.error);
                          },
                        ),
                      ],
                    ),
                    title: Text(time.nome),
                    subtitle: Text(
                      'P: ${time.pontos} | J: ${time.jogos} | V: ${time.vitorias} | SG: ${time.saldoDeGols}',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/detalhes',
                        arguments: time,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        );
      default:
        return Container();
    }
  }
}
