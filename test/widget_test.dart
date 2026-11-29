import 'package:flutter_test/flutter_test.dart';
import 'package:flextrack/main.dart';

void main() {
  testWidgets('FlexTrackApp smoke test builds cleanly', (WidgetTester tester) async {
    await tester.pumpWidget(const FlexTrackApp());
    expect(find.byType(FlexTrackApp), findsOneWidget);
  });
}
