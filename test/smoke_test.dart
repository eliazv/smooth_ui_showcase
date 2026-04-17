import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_ui_showcase/main.dart';

void main() {
  testWidgets('showcase app builds', (tester) async {
    await tester.pumpWidget(const SmoothUIShowcaseApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('smooth_ui Showcase'), findsOneWidget);
  });
}
