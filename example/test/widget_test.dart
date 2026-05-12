import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the example label', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    expect(find.text('ai_companion example'), findsWidgets);
  });
}
