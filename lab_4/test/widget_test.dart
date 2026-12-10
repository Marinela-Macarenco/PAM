import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_lab4/app.dart';

import 'helpers/test_data.dart';

void main() {
  Future<void> waitForHome(WidgetTester tester) async {
    for (var attempt = 0; attempt < 30; attempt++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byKey(const Key('doctorSearchField')).evaluate().isNotEmpty) {
        return;
      }
    }
    fail('Ecranul principal nu a terminat încărcarea.');
  }

  testWidgets('afișează și caută datele primite de la repository', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final data = loadTestMedicalData();
    await tester.pumpWidget(
      MediCareApp(repository: MemoryMedicalRepository(data)),
    );
    await waitForHome(tester);

    expect(find.text('Hi, Jonathan'), findsOneWidget);
    expect(find.text('Dr. Emmly Lestiryno'), findsOneWidget);
    expect(find.text('2 rezultate'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('doctorSearchField')), 'Sonja');
    await tester.pump();
    expect(find.text('Dr. Sonja Litel'), findsOneWidget);
    expect(find.text('Dr. Emmly Lestiryno'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
