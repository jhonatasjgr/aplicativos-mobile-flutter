import 'package:flutter/material.dart';

//Widget de botão personalizado
class BotaoPersonalizado extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final Color? corFundo; // Cor de fundo opcional

  // Construtor que recebe o texto, função de callback e cor opcional
  const BotaoPersonalizado({
    super.key,
    required this.texto,
    required this.onPressed,
    this.corFundo, // Parâmetro opcional para cor
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            corFundo ?? Colors.blue, // Usa cor personalizada ou azul padrão
        foregroundColor: Colors.white, // Cor do texto
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(texto),
    );
  }
}

//widget de input de teclado numerico
class InputNumerico extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;

  // construtor que recebe o controlador e o texto de dica
  // controller serve para controlar o valor do input e pegar o valor digitado
  const InputNumerico({
    super.key,
    required this.controller,
    required this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number, // Define o teclado numérico
      decoration: InputDecoration(
        hintText: placeholder,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10), // Bordas arredondadas
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        hintStyle: TextStyle(color: Colors.grey), // Estilo do texto de dica
        filled: true, // prenche o fundo com cor clara
        fillColor: Colors.grey[200], // Cor de fundo clara
      ),
      style: TextStyle(fontSize: 18),
    );
  }
}
