
import 'package:flutter_test/flutter_test.dart';
import 'package:montevela_bali/main.dart';

void main() {
  testWidgets('Montevela Bali app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const MontevelaApp());

    expect(find.text('MONTEVELA'), findsOneWidget);
    expect(find.text('Explore Our Experience'), findsOneWidget);
  });
}
