import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:garce_mobprog/main.dart';
import 'package:garce_mobprog/providers/app_provider.dart';

void main() {
  test('has 10 posts and 20 notifications', () {
    final provider = AppProvider();
    expect(provider.posts.length, 12);
    expect(provider.notifications.length, 20);
    expect(provider.unreadCount, 6);
    provider.markAllAsRead();
    expect(provider.unreadCount, 0);
  });

  testWidgets('switches tabs and counts likes', (tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ConnectlyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.dynamic_feed).last);
    await tester.pumpAndSettle();

    final title = find.descendant(
        of: find.byType(AppBar), matching: find.text('Newsfeed'));
    expect(title, findsOneWidget);

    await tester.tap(find.text('Like').first);
    await tester.pump();
    expect(find.text('11 likes · 0 comments'), findsOneWidget);
  });

  testWidgets('profile tabs and follow button work', (tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ConnectlyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.person).last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pump();
    expect(find.text('251 Followers · 180 Following'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Education'), findsOneWidget);

    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('detail screen likes stay in sync', (tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ConnectlyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.dynamic_feed).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('I can do this all day! #AvengersAssemble'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.text('11 Likes'), findsOneWidget);
    await tester.tap(find.text('Liked'));
    await tester.pump();
    expect(find.text('10 Likes'), findsOneWidget);
    await tester.tap(find.text('Like'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('11 likes · 0 comments'), findsOneWidget);
  });
}
