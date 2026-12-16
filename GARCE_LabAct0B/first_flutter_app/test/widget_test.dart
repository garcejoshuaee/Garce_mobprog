import 'package:flutter_test/flutter_test.dart';
import 'package:first_flutter_app/main.dart';

void main() {
  testWidgets('shows student name and section', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Joshua Alexis L. Garce'), findsOneWidget);
    expect(find.text('INF 245'), findsOneWidget);
  });
}
