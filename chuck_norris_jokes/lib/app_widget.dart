// lib/app_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import do Google Fonts
import 'package:provider/provider.dart';

// Imports do Nucleo
import 'nucleo/rede/cliente_http.dart';

// Imports da Camada de Dados (Data)
import 'piadas/data/fontes_dados/piada_fonte_dados.dart';
import 'piadas/data/repository/repository_piada.dart';

// Imports da Camada de Domínio (Domain)
import 'piadas/domain/repository/piada_repository.dart';

// Imports da Camada de Apresentação
import 'piadas/apresentacao/provider/piada_provider.dart';
import 'piadas/apresentacao/paginas/pagina_splash.dart';
import 'piadas/apresentacao/paginas/pagina_lista.dart';
import 'piadas/apresentacao/paginas/pagina_detalhe.dart';

// --- CLASSE DE TEMAS MOVIDA PARA CÁ ---
class AppTemas {
  static final temaClaro = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    textTheme: GoogleFonts.latoTextTheme(ThemeData.light().textTheme),
    useMaterial3: true,
  );

  static final temaEscuro = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
    textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme),
    useMaterial3: true,
  );
}
// -------------------------------------

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // --- INJEÇÃO DE DEPENDÊNCIA ATUALIZADA ---

        // Camada de Rede/Dados
        Provider(create: (_) => ClienteHttp()),
        Provider<PiadaFonteDados>(
          // Interface/Impl atualizada
          create: (ctx) => PiadaFonteDadosImpl(
            cliente: ctx.read<ClienteHttp>(),
          ),
        ),

        // Camada de Domínio (Repositório)
        Provider<PiadaRepository>(
          // Interface/Impl atualizada
          create: (ctx) => RepositoryPiadaImpl(
            fonteDados: ctx.read<PiadaFonteDados>(),
          ),
        ),

        // Camada de Apresentação (Provider)
        // O Caso de Uso (UseCase) foi removido
        ChangeNotifierProvider(
          create: (ctx) => PiadaProvider(
            piadaRepository:
                ctx.read<PiadaRepository>(), // Dependência atualizada
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Chuck Norris Piadas',
        debugShowCheckedModeBanner: false,

        // Configuração de Temas
        theme: AppTemas.temaClaro,
        darkTheme: AppTemas.temaEscuro,
        themeMode: ThemeMode.system,

        // --- ROTAS ATUALIZADAS ---
        initialRoute: PaginaSplash.rota,
        routes: {
          PaginaSplash.rota: (ctx) => const PaginaSplash(),
          PaginaLista.rota: (ctx) => const PaginaLista(),
          PaginaDetalhe.rota: (ctx) => const PaginaDetalhe(),
        },
      ),
    );
  }
}
