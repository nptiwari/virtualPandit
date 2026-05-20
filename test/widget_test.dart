import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_pandit/main.dart';

void main() {
  testWidgets('App launches and shows bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const VirtualPanditApp());
    await tester.pumpAndSettle();
    expect(find.text('Pandits'), findsOneWidget);
    expect(find.text('Mantras'), findsOneWidget);
  });
}
