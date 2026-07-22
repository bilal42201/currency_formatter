import 'package:currency_formatter_example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders currency formatter demo', (WidgetTester tester) async {
    await tester.pumpWidget(const CurrencyFormatterExampleApp());

    expect(find.text('Currency Formatter'), findsOneWidget);
    expect(find.text('Amount'), findsOneWidget);
    expect(find.text('Currency'), findsOneWidget);
  });
}
