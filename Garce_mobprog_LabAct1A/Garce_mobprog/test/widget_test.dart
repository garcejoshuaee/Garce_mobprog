import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:garce_mobprog/main.dart';

void main() {
  testWidgets('shows posts, one image, and counts likes', (tester) async {
    tester.view.physicalSize = const Size(360, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Steve Rogers'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('10 likes'), findsOneWidget);

    await tester.tap(find.text('Like').first);
    await tester.pump();

    expect(find.text('11 likes'), findsOneWidget);
  });
}
