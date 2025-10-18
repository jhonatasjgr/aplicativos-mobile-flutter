import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'providers/times_provider.dart';
import 'repositories/times_repository.dart';
import 'screens/home_screen.dart';
import 'screens/detalhes_time_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TimesProvider(TimesRepository()),
      child: MaterialApp(
        title: 'Campeonato Brasileiro',
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/detalhes': (context) => const DetalhesTimeScreen(),
        },
      ),
    );
  }
}
