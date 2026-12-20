import 'package:flutter/material.dart';
import 'package:flutter_chat_app/components/my_drawer.dart';
import 'package:flutter_chat_app/components/user_tile.dart';
import 'package:flutter_chat_app/theme/light_mode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

void main() {
  testWidgets('Lucide icons support drawer and settings navigation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: lightMode,
        home: Scaffold(
          appBar: AppBar(),
          drawer: const MyDrawer(),
          body: const UserTile(text: 'Alex'),
        ),
      ),
    );

    expect(find.byIcon(LucideIcons.user), findsOneWidget);
    await tester.tap(find.byIcon(LucideIcons.menu));
    await tester.pumpAndSettle();
    expect(find.byIcon(LucideIcons.messageSquare), findsOneWidget);
    expect(find.byIcon(LucideIcons.house), findsOneWidget);
    expect(find.byIcon(LucideIcons.logOut), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.settings));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    await tester.tap(find.byIcon(LucideIcons.arrowLeft));
    await tester.pumpAndSettle();
    expect(find.byIcon(LucideIcons.menu), findsOneWidget);
  });
}
