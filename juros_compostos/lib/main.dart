import 'package:flutter/material.dart';

import 'calculadoraJurosCompostos.dart';
import 'widgetsProprios.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Juros Compostos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculadoraJurosCompostosTela(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraJurosCompostosTela extends StatefulWidget {
  const CalculadoraJurosCompostosTela({super.key});

  @override
  _CalculadoraJurosCompostosTelaState createState() =>
      _CalculadoraJurosCompostosTelaState();
}

class _CalculadoraJurosCompostosTelaState
    extends State<CalculadoraJurosCompostosTela> {
  // variáveis para controlar os campos de entrada
  // serve para pegar o valor digitado e controlar o valor do input
  final TextEditingController controladorValorInicial = TextEditingController();
  final TextEditingController controladorTaxaJuros = TextEditingController();
  final TextEditingController controladorTempoMeses = TextEditingController();

  // resultados do cálculo
  List<double> montantesPorMes = [];
  double montanteFinal = 0.0;
  double jurosTotais = 0.0;

  bool resultadosVisiveis =
      false; // controla se o componente de resultados deve ser exibido

  void calcularJuros() {
    // pegar os valores dos campos
    double valorInicial = double.parse(controladorValorInicial.text);
    double taxaJurosMensal = double.parse(controladorTaxaJuros.text);
    int tempoMeses = int.parse(controladorTempoMeses.text);

    // Calcular juros compostos
    setState(() {
      // função padrão do flutter para atualizar a interface
      montantesPorMes = calcularJurosCompostosMensais(
        valorInicial,
        taxaJurosMensal,
        tempoMeses,
      );
      montanteFinal = montantesPorMes.isNotEmpty ? montantesPorMes.last : 0.0;
      jurosTotais = montanteFinal - valorInicial;
      resultadosVisiveis = true;
    });
  }

  void limparTodosCampos() {
    setState(() {
      // função padrão do flutter para atualizar a interface
      controladorValorInicial.clear();
      controladorTaxaJuros.clear();
      controladorTempoMeses.clear();
      montantesPorMes.clear();
      montanteFinal = 0.0;
      jurosTotais = 0.0;
      resultadosVisiveis = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Juros Compostos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white, // co do texto do nav
      ),
      body: SingleChildScrollView(
        // widget que permite rolar a tela se o conteúdo for maior que a tela
        padding: const EdgeInsets.all(20.0), // espaçamento interno
        child: Column(
          crossAxisAlignment: CrossAxisAlignment
              .stretch, // estica os filhos para ocupar a largura maxima
          children: [
            const Text(
              // primeiro elemento da coluna é o título
              'Simule seu Investimento',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 30,
            ), // margin entre o título e os campos abaixo

            InputNumerico(
              controller: controladorValorInicial,
              placeholder: 'Valor inicial (R\$)',
            ),
            const SizedBox(height: 15),

            InputNumerico(
              controller: controladorTaxaJuros,
              placeholder: 'Taxa de juros mensal (%)',
            ),
            const SizedBox(height: 15),

            InputNumerico(
              controller: controladorTempoMeses,
              placeholder: 'Tempo (meses)',
            ),
            const SizedBox(height: 30), // espaçamento antes dos botões
            // botões
            Row(
              children: [
                Expanded(
                  // faz o botão ocupar todo o espaço disponível
                  child: BotaoPersonalizado(
                    texto: 'Calcular',
                    onPressed: calcularJuros,
                  ),
                ),
                const SizedBox(width: 15), // espaçamento entre os botões
                Expanded(
                  child: BotaoPersonalizado(
                    texto: 'Limpar',
                    onPressed: limparTodosCampos,
                    corFundo: Colors.grey[600], // Cor cinza para o botão limpar
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (resultadosVisiveis) ...[
              // só mostra os resultados se essa variável for true
              Container(
                //  widget container para estilizar o componente de resultados
                padding: const EdgeInsets.all(20), // espaçamento interno
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.green[300]!),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Resultado do Investimento',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 15),

                    Text(
                      'Valor Final: R\$ ${montanteFinal.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      'Juros Ganhos: R\$ ${jurosTotais.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors
                            .green[700], //green[700] para um verde mais escuro
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              if (montantesPorMes.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.blue[300]!),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // alinha o texto à esquerda
                    children: [
                      Text(
                        'Evolução Mensal',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        // container com altura fixa e scroll interno para os meses
                        height: 200,
                        child: ListView.builder(
                          // construtor de listas dinâmicas
                          itemCount: montantesPorMes
                              .length, // número de itens na lista
                          itemBuilder: (context, index) {
                            // função que constrói cada item da lista
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 5,
                              ), // espaçamento entre os itens
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween, // espaça os textos para as extremidades
                                children: [
                                  Text(
                                    'Mês ${index + 1}:', // começa do mês ser 1 e não 0
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight
                                          .w500, // peso da fonte médio
                                    ),
                                  ),
                                  Text(
                                    'R\$ ${montantesPorMes[index].toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // libera os controladores quando a tela é destruída
    // free(variavel)
    controladorValorInicial.dispose();
    controladorTaxaJuros.dispose();
    controladorTempoMeses.dispose();
    super.dispose();
  }
}
