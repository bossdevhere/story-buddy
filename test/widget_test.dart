import 'package:flutter_test/flutter_test.dart';
import 'package:storybuddy/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Story Buddy smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: StoryBuddyApp()));

    // Verify that the title is present
    expect(find.text('🤖 Story Buddy'), findsOneWidget);
    expect(find.text('📖 Read Me A Story'), findsOneWidget);
  });
}
