import 'package:flutter/material.dart';
import 'calculadoraJuros.dart';
//  Aplicativo de Juros Compostos
// Capital inicial (para cada investimento).
// Aplicação mensal (para cada investimento).
// Período em meses (compartilhado entre os dois).
// Taxa de juros mensal (para cada investimento).

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // esse é widget raiz do aplicativo, serve para configurar o tema e a tela inicial
  // o tema define as cores e estilos visuais do aplicativo
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Juros Compostos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Calculadora de Juros Compostos'),
    );
  }
}

// tela inicial do aplicativo, onde o usuário pode inserir os dados e ver os resultados
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState(); // cria o estado mutável para a tela inicial
}

class _MyHomePageState extends State<MyHomePage> {
  // controladores para os campos de texto, permitem acessar e modificar o texto inserido
  final TextEditingController _capital1Controller = TextEditingController();
  final TextEditingController _juros1Controller = TextEditingController();
  final TextEditingController _capital2Controller = TextEditingController();
  final TextEditingController _juros2Controller = TextEditingController();
  final TextEditingController _periodoController = TextEditingController();

  // variáveis para armazenar os resultados dos cálculos
  double? _resultado1;
  double? _resultado2;

  void _calcular() {
    setState(() {
      // obtém os valores dos campos de texto e converte para os tipos apropriados
      double capital1 = double.tryParse(_capital1Controller.text) ?? 0;
      double juros1 = double.tryParse(_juros1Controller.text) ?? 0;
      double capital2 = double.tryParse(_capital2Controller.text) ?? 0;
      double juros2 = double.tryParse(_juros2Controller.text) ?? 0;
      int periodo = int.tryParse(_periodoController.text) ?? 0;

      // calcula os resultados para os dois investimentos
      _resultado1 = calcularMontante(capital1, juros1, periodo, capital1);
      _resultado2 = calcularMontante(capital2, juros2, periodo, capital2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Investimento 1',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: _capital1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Capital Inicial'),
              ),
              TextField(
                controller: _juros1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Taxa de Juros (%)',
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Investimento 2',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: _capital2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Capital Inicial'),
              ),
              TextField(
                controller: _juros2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Taxa de Juros (%)',
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _periodoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Período (meses)'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calcular,
                child: const Text('Calcular'),
              ),
              const SizedBox(height: 20),
              if (_resultado1 != null)
                Text(
                  'Montante do Investimento 1: R\$ ${_resultado1!.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16),
                ),
              if (_resultado2 != null)
                Text(
                  'Montante do Investimento 2: R\$ ${_resultado2!.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _calcular,
        tooltip: 'Calcular',
        child: const Icon(Icons.calculate),
      ),
    );
  }
}

Widget meuInput(String label, TextEditingController controller) {
  return TextField(
    controller: controller,
    keyboardType: TextInputType.number, // tipo de teclado numérico
    decoration: InputDecoration(
      labelText: label,
    ), // label do campo (placeholder)
  );
}
