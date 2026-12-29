import 'package:chatsphere/features/chat/presentation/chat_screen.dart';
import 'package:chatsphere/features/chat/presentation/inbox_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Inbox filters the list to group conversations', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: InboxScreen()),
    );

    await tester.tap(find.text('Groupes'));
    await tester.pumpAndSettle();

    expect(find.text('Équipe design'), findsOneWidget);
    expect(find.text('Voyage du week-end'), findsOneWidget);
    expect(find.text('Sarah Martin'), findsNothing);
  });

  testWidgets('Sending a message adds it to the conversation', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ChatScreen(conversationId: 'sarah')),
    );

    await tester.enterText(find.byType(TextField), 'Salut !');
    await tester.tap(find.byTooltip('Envoyer'));
    await tester.pumpAndSettle();

    expect(find.text('Salut !'), findsOneWidget);
  });
}
