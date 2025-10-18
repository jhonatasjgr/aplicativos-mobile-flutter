import 'dart:math';


List<double> calcularJurosCompostosMensais(double valor, double taxaJuros, int tempo) {
  List<double> montantes = []; // lista para armazenar os montantes mensais
  for (int i = 1; i <= tempo; i++) { // vai do mês 1 até o tempo total adicionando na lista
    double montante = calcularJurosCompostos(valor, taxaJuros, i); // calcula o montante para cada mês
    montantes.add(montante);
  }
  return montantes;
}

double calcularJurosCompostos(double valor, double taxaJuros, int tempo) {
  // Convertendo a taxa de juros de porcentagem para decimal
  double taxaDecimal = taxaJuros / 100;

  // Calculando o montante usando a fórmula de juros compostos
  double montante = valor * pow((1 + taxaDecimal), tempo);

  return montante;
}