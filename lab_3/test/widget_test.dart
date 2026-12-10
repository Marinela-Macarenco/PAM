import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_design/app.dart';
import 'package:medicare_design/data/repositories/medical_repository.dart';

void main() {
  Future<void> waitForHome(WidgetTester tester) async {
    for (var attempt = 0; attempt < 20; attempt++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byKey(const Key('doctorSearchField')).evaluate().isNotEmpty) {
        return;
      }
    }
    fail('Home screen did not finish loading.');
  }

  testWidgets('loads JSON, filters doctors and opens details', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MediCareApp(
        repository: AssetMedicalRepository(loadingDelay: Duration.zero),
      ),
    );
    await waitForHome(tester);

    expect(find.text('Dr. Emmly Lestiryno'), findsOneWidget);
    expect(find.text('4 rezultate'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('doctorSearchField')), 'Child');
    await tester.pump();
    expect(find.byKey(const Key('doctor-doctor-004')), findsOneWidget);
    expect(find.text('Dr. Emmly Lestiryno'), findsNothing);

    await tester.enterText(
      find.byKey(const Key('doctorSearchField')),
      'medic inexistent',
    );
    await tester.pump();
    expect(
      find.text('Nu am găsit medici pentru criteriile alese.'),
      findsOneWidget,
    );

    await tester.enterText(find.byKey(const Key('doctorSearchField')), '');
    await tester.pump();
    await tester.scrollUntilVisible(
      find.byKey(const Key('doctor-doctor-001')),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('doctor-doctor-001')));
    await tester.pumpAndSettle();
    expect(find.text('Doctor details'), findsOneWidget);
  });
}
