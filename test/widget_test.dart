import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/state/cart_state.dart';

void main() {
  testWidgets('Mini Katalog app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      CartProvider(
        notifier: CartManager(),
        child: const MyApp(),
      ),
    );

    // Verify that our Turkish title and subtitle are visible.
    expect(find.text('Hediye Rehberi'), findsOneWidget);
    expect(find.text('Sevdikleriniz için en uygun hediyeyi bulalım.'), findsOneWidget);
  });
}
