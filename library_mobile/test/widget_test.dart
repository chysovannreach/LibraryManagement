import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:library_mobile/main.dart';
import 'package:library_mobile/services/book_api.dart';

Future<void> _tapLogIn(WidgetTester tester) async {
  final logInButton = find.text('Log in');
  await tester.ensureVisible(logInButton);
  await tester.tap(logInButton);
  await tester.pumpAndSettle();
}

Future<void> _openCatalogAsGuest(WidgetTester tester) async {
  await tester.tap(find.text('Get started'));
  await tester.pumpAndSettle();
  await _tapLogIn(tester);
  await tester.tap(find.text('Continue as guest'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('welcome opens registration and login screens', (tester) async {
    final client = MockClient((_) async => http.Response('[]', 200));

    await tester.pumpWidget(
      LibraryApp(
        api: BookApi(client: client, baseUrl: 'http://test/api'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('library'), findsOneWidget);
    expect(find.text('Your library'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Already have an account?'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('Start your library'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.byTooltip('Back to welcome'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to welcome'));
    await tester.pumpAndSettle();

    expect(find.text('Your library'), findsOneWidget);
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    await _tapLogIn(tester);

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byTooltip('Back to welcome'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to welcome'));
    await tester.pumpAndSettle();
    await _tapLogIn(tester);

    expect(find.text('Welcome back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to welcome'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back to welcome'));
    await tester.pumpAndSettle();
    await _tapLogIn(tester);

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('can continue to the catalog as a guest', (tester) async {
    final client = MockClient((_) async => http.Response('[]', 200));

    await tester.pumpWidget(
      LibraryApp(
        api: BookApi(client: client, baseUrl: 'http://test/api'),
      ),
    );
    await tester.pumpAndSettle();

    await _openCatalogAsGuest(tester);

    expect(find.text('Your collection'), findsOneWidget);
  });

  testWidgets('loads the catalog and filters books by search', (tester) async {
    final client = MockClient((request) async {
      expect(request.url.path, '/api/books');
      return http.Response(
        jsonEncode([
          {
            'id': 1,
            'title': 'The Left Hand of Darkness',
            'author': 'Ursula K. Le Guin',
            'category': 'Science Fiction',
            'isbn': '',
            'copies': 3,
          },
          {
            'id': 2,
            'title': 'Pride and Prejudice',
            'author': 'Jane Austen',
            'category': 'Classic',
            'isbn': '9780141439518',
            'copies': 2,
          },
        ]),
        200,
      );
    });

    await tester.pumpWidget(
      LibraryApp(
        api: BookApi(client: client, baseUrl: 'http://test/api'),
      ),
    );
    await tester.pumpAndSettle();

    await _openCatalogAsGuest(tester);

    expect(find.text('The Left Hand of Darkness'), findsOneWidget);
    expect(find.text('Pride and Prejudice'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Austen');
    await tester.pumpAndSettle();

    expect(find.text('Pride and Prejudice'), findsOneWidget);
    expect(find.text('The Left Hand of Darkness'), findsNothing);
  });

  testWidgets('shows a retry prompt when the server is unavailable', (
    tester,
  ) async {
    final client = MockClient((_) async => http.Response('Unavailable', 503));

    await tester.pumpWidget(
      LibraryApp(
        api: BookApi(client: client, baseUrl: 'http://test/api'),
      ),
    );
    await tester.pumpAndSettle();

    await _openCatalogAsGuest(tester);

    expect(
      find.text('Could not connect to the library server.'),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);
  });
}
