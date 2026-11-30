import 'package:flutter_test/flutter_test.dart';
import 'package:montevela_bali/main.dart';

void main() {
  testWidgets('Montevela Bali opens Login Screen',
      (WidgetTester tester) async {

    await tester.pumpWidget(const MontevelaApp());

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);
  });
}