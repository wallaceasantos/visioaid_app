import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('Onboarding screen shows up', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VisioAidApp());

    // Verify that the onboarding screen is displayed with its initial text.
    expect(find.text('Toque para iniciar'), findsOneWidget);
  });
}
