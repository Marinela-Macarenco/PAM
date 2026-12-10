import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_design/main.dart';

void main() {
  testWidgets('navigates to appointment and selects options', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MediCareApp());
    expect(find.text('Hi, Jonathan'), findsOneWidget);

    await tester.tap(find.byKey(const Key('homeAppointmentCard')));
    await tester.pumpAndSettle();
    expect(find.text('Dr.Upul'), findsOneWidget);

    await tester.tap(find.byKey(const Key('time-0')));
    await tester.scrollUntilVisible(
      find.byKey(const Key('date-1')),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const Key('date-1')));
    await tester.scrollUntilVisible(
      find.byKey(const Key('bookButton')),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const Key('bookButton')));
    await tester.pump();
    expect(find.text('Appointment booked: Mon 5 at 10.00 AM'), findsOneWidget);
  });
}
