import 'package:flutter_test/flutter_test.dart';
import 'package:door_scan/main.dart';

void main() {
  testWidgets('shows the title and counts taps', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text(appTitle), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byTooltip('Increment'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
