
import 'package:flutter_test/flutter_test.dart';
import 'package:qivita/app.dart';

void main() {
  testWidgets('Qivita app displays Home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const QivitaApp());

    expect(find.text('Qivita'), findsOneWidget);
    expect(find.text('Welcome to Qivita'), findsOneWidget);
    expect(
      find.text('Discover Traditional Chinese Medicine'),
      findsOneWidget,
    );
  });
}
