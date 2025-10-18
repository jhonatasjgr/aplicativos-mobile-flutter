# 📱 Campeonato Brasileiro - Mobile App (Flutter/Dart)

Aplicativo mobile para acompanhamento do Campeonato Brasileiro, construído com Flutter e Dart. O projeto utiliza dados locais (JSON) e segue boas práticas de arquitetura e UX para criar uma experiência responsiva e funcional.

---

## 📋 Descrição do Projeto

Este projeto consiste no desenvolvimento de um aplicativo mobile para acompanhamento do Campeonato Brasileiro de Futebol. O app exibe a classificação dos 20 times, estatísticas detalhadas de cada time e permite busca/filtragem, apresentando indicadores visuais para zonas de classificação (Libertadores, Sul-Americana e rebaixamento).

O objetivo é aplicar conceitos essenciais do desenvolvimento mobile com Flutter: navegação, gerenciamento de estado, consumo de dados locais, tratamento de erros e design responsivo.

---

## 🎯 Objetivos de Aprendizagem

- Implementar navegação entre telas com passagem de parâmetros
- Gerenciar estado da aplicação (Provider / Riverpod / Bloc — escolha no projeto)
- Consumir dados locais (JSON em `assets/`) de forma assíncrona
- Aplicar princípios de UI/UX e Material Design
- Tratar estados (loading, sucesso, erro) e exibir feedback ao usuário
- Implementar animações de transição simples entre telas

---

## 📱 Funcionalidades

- Lista dos 20 times ordenada por pontuação
  - Exibe: posição, escudo, nome, pontos, jogos, vitórias, empates, derrotas, gols pró, gols contra e saldo de gols
  - Indicadores visuais para zonas (Libertadores, Sul-Americana, rebaixamento)
  - Busca / filtro por nome do time
- Tela de detalhes do time
  - Histórico de títulos
  - Estatísticas detalhadas da temporada
  - Escudo em alta resolução
- Estados de loading e erro ao carregar dados
- Animações de transição entre a lista e a tela de detalhes

---

## 🛠 Requisitos Técnicos

- Dados armazenados localmente em `assets/data/times.json`
- Carregamento assíncrono com tratamento de erros
- Design responsivo para diferentes tamanhos de tela
- Seguir Material Design Guidelines
- Estados de loading e erro visíveis
- Animações de transição entre telas

---

## 📂 Estrutura do Projeto

Principais pastas e arquivos:

- `lib/`
  - `main.dart` — ponto de entrada
  - `models/` — modelos de dados (ex.: `time_model.dart`)
  - `providers/` — providers ou gerenciadores de estado
  - `repositories/` — carregamento de dados (ex.: `times_repository.dart`)
  - `screens/` — telas (ex.: `home_screen.dart`, `detalhes_time_screen.dart`)
  - `widgets/` — componentes reaproveitáveis
- `assets/`
  - `data/times.json` — arquivo com dados dos times
  - `images/` — escudos e imagens utilizadas
- `pubspec.yaml` — dependências e assets

---

## 📦 Dependências Recomendadas

Exemplos úteis (ver `pubspec.yaml` para versão instalada neste projeto):

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1       # gerenciamento de estado (opcional)
  fl_chart: ^0.65.0      # gráficos (opcional)
  shared_preferences: ^2.2.2 # persistência local (favoritos)
```

Use `flutter pub get` após qualquer alteração no `pubspec.yaml`.

---

## 🚀 Como Rodar o Projeto (Desenvolvimento)

1. Instale o Flutter (veja https://docs.flutter.dev/get-started/install)
2. Na raiz do projeto, recupere dependências:

```powershell
flutter pub get
```

3. Rode o app em um dispositivo conectado ou emulador:

```powershell
flutter run
```

4. Para rodar em modo release/gerar APK:

```powershell
flutter build apk --release
```

Observação: se você editar `pubspec.yaml` para assets, confirme que a seção `assets:` aponta para `assets/images/` e `assets/data/times.json`.

---

## 🔧 Verificações e Scripts Úteis

- Checar formatação e aplicar o formatter:

```powershell
flutter format .
```

- Executar testes (se houver):

```powershell
flutter test
```

---

## ✅ Checklist do Projeto

- [x] Exibir lista de times ordenada por pontos
- [x] Tela de detalhes com estatísticas e títulos
- [x] Dados locais em `assets/data/times.json`
- [x] Estados de loading e erro
---

## 📝 Contribuindo

Contribuições são bem-vindas. Siga estas etapas:

1. Fork do repositório
2. Crie uma branch com a sua feature: `git checkout -b feature/minha-feature`
3. Faça commits claros e atômicos
4. Abra um Pull Request descrevendo a mudança

Por favor, mantenha o padrão de código e atualize a documentação quando necessário.

---

## ⚠️ Problemas Comuns

- Assets não carregam: verifique `pubspec.yaml` para garantir que `assets/` está incluído.
- Imagem não encontrada: confirme o nome do arquivo e a extensão em `assets/images/`.
- Erro JSON: valide o `assets/data/times.json` com um validador JSON.

---

## 🧾 Licença

Este projeto está sob a licença MIT.

---

Obrigado por utilizar este projeto — divirta-se construindo e aprendendo com Flutter!