import 'package:flutter_test/flutter_test.dart';

import 'package:mboka_resto/main.dart';

void main() {
  testWidgets('Affiche la page de bienvenue', (WidgetTester tester) async {
    await tester.pumpWidget(const MbokaRestoApp());
    // Le logo flotte en boucle : on avance le temps au lieu de pumpAndSettle.
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Bienvenue sur'), findsOneWidget);
    expect(find.text('MBOKA'), findsOneWidget);
    expect(find.text('RESTO'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);
  });
}
