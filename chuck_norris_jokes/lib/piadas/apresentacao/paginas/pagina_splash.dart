import 'package:flutter/material.dart';
import 'pagina_lista.dart';

class PaginaSplash extends StatefulWidget {
  const PaginaSplash({super.key});

  static const String rota = '/';

  @override
  State<PaginaSplash> createState() => _PaginaSplashState();
}

class _PaginaSplashState extends State<PaginaSplash> {
  @override
  void initState() {
    super.initState();
    _navegarParaHome();
  }

  void _navegarParaHome() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.of(context).pushReplacementNamed(PaginaLista.rota);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.tag_faces_rounded, size: 100),
            SizedBox(height: 20),
            Text("Chuck Norris Piadas",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
