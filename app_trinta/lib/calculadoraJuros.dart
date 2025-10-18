import 'package:flutter/material.dart';
import 'dart:math';

double calcularMontante(
  double capitalInicial,
  double taxaJuros,
  int periodo,
  double aplicacaoMensal,
) {
  double montante = capitalInicial * (pow((1 + taxaJuros / 100), periodo));
  for (int i = 1; i <= periodo; i++) {
    montante += aplicacaoMensal * (pow((1 + taxaJuros / 100), (periodo - i)));
  }
  return montante;
}
