import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pjam_movie_tracker/ui/widgets/error_message.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_grid.dart';

void main() {
  testWidgets('MovieGrid mostra um texto quando não há filmes', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MovieGrid(movies: [], emptyText: 'Sem filmes'),
        ),
      ),
    );

    expect(find.text('Sem filmes'), findsOneWidget);
  });

  testWidgets('ErrorMessage chama onRetry ao tocar no botão', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorMessage(message: 'Erro', onRetry: () => retries++),
        ),
      ),
    );

    await tester.tap(find.text('Tentar novamente'));

    expect(find.text('Erro'), findsOneWidget);
    expect(retries, 1);
  });
}
