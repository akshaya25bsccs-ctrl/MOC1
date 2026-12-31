import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meeting_memo/main.dart';

void main() {
  testWidgets('Home screen shows app title and sample meetings', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('MeetingMemo'), findsOneWidget);
    expect(find.text('New Meeting'), findsOneWidget);
    expect(find.text('Weekly Team Sync'), findsOneWidget);
  });
}
