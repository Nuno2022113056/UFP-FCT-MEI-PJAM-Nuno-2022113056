# PJAM — MovieManager 🎬

Aplicação móvel de gestão pessoal de filmes, desenvolvida em Flutter.

**Autor:** Nuno Ricardo Matos da Silva (2022113056)  
**Unidade curricular:** Projeto de Aplicações Móveis (PJAM)  
**Curso:** Mestrado em Engenharia Informática — Universidade Fernando Pessoa  
**Ano letivo:** 2026/2027

## Tema

Aplicação ao estilo IMDb/MyAnimeList, onde o utilizador pode pesquisar
filmes, consultar os seus detalhes e organizá-los em listas pessoais
("Vistos" e "Planeio ver"), com nota pessoal e estatísticas de perfil.
Os dados dos filmes são obtidos a partir da API pública do TMDB
(The Movie Database). Conforme o enunciado, o foco do projeto é o front-end.

## Funcionalidades

- Ecrã de entrada com formulário validado e preferências
- Home com filas de Destaques e Novidades, e página "Ver Tudo"
- Pesquisa por título e navegação por género
- Detalhe do filme: sinopse, duração, géneros, realização e elenco
- Listas "Vistos" e "Planeio ver", com nota pessoal de 1 a 10
- Perfil com estatísticas calculadas a partir das listas
- Tema claro e escuro
- Listas, notas, perfil e preferências guardados no dispositivo
- Mensagem de erro com nova tentativa quando não há internet

## Tecnologias

| Área | Solução |
|---|---|
| Interface | Flutter (Material 3) |
| Gestão de estado | `provider` (`ChangeNotifier`) |
| Rede | `http` e API do TMDB |
| Persistência das listas e notas | SQLite (`sqflite`) |
| Persistência do perfil e preferências | `shared_preferences` |
| Testes | `flutter_test` |

## Estrutura

```
lib/
  exceptions/ TmdbException
  models/     Movie, MovieDetails, CastMember, Genre
  services/   TmdbService (pedidos à API), SqliteDB (base de dados)
  state/      LibraryStore (listas e notas), ProfileStore (perfil e preferências)
  ui/         tema, páginas (pages) e componentes reutilizáveis (widgets)
test/         testes unitários e de widgets
```

## Como executar

Requer o Flutter com Dart 3.13.5 ou superior.

1. O token do TMDB não está no repositório, por segurança. Criar um ficheiro
   `env.json` na raiz do projeto (já vem incluído no ZIP entregue no Canvas):

   ```json
   {
     "TMDB_TOKEN": "API Read Access Token do TMDB"
   }
   ```

2. Instalar as dependências e executar:

   ```
   flutter pub get
   flutter run --dart-define-from-file=env.json
   ```

3. Correr os testes (opcional):

   ```
   flutter test
   ```

## Créditos

This product uses the TMDB API but is not endorsed or certified by TMDB.
Dados e imagens: [The Movie Database (TMDB)](https://www.themoviedb.org)
