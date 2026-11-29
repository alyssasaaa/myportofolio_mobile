import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Open the competition form and return home using the drawer', (
    tester,
  ) async {
    final api = ApiClient(
      MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/api/v1/auth/token/');
        return http.Response('{"token":"test-token"}', 200);
      }),
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider.value(value: api),
          ChangeNotifierProvider(create: (_) => AuthState(api)),
        ],
        child: MaterialApp(home: MyHomePage()),
      ),
    );
    expect(find.text('MyPortfolio'), findsOneWidget);

    await tester.tap(find.byType(DrawerButton));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Add Competitions'));
    await tester.pumpAndSettle();
    final login = find.widgetWithText(ElevatedButton, 'Login');
    expect(login, findsOneWidget);
    expect(find.text('Add Competition Form'), findsNothing);
    await tester.enterText(find.byType(TextFormField).first, 'owner');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.tap(login);
    await tester.pumpAndSettle();
    expect(find.text('Add Competition Form'), findsOneWidget);

    await tester.tap(find.byType(DrawerButton));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Home'));
    await tester.pumpAndSettle();
    expect(find.text('MyPortfolio'), findsOneWidget);
  });
}
