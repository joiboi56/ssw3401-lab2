import 'package:flutter_test/flutter_test.dart';
import 'package:ssw3401_lab2/main.dart';

void main() {
  testWidgets('App loads home title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyMasjidApp());
    expect(find.text('Which Masjid Today?'), findsOneWidget);
  });
}
