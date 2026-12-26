import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aaska_sanitation/main.dart';

void main() {
  testWidgets('showroom opens from the splash screen', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const AaskaApp());

    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();

    expect(find.text('Featured fittings'), findsOneWidget);
    expect(find.text('AASKA'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Curated bathroom sets'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Curated bathroom sets'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Guest Powder Room'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Add set').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enquire'));
    await tester.pumpAndSettle();
    expect(find.text('3 FITTINGS SELECTED'), findsOneWidget);
  });
}
