import 'package:flutter_test/flutter_test.dart';
import 'package:prisma/app.dart';

void main() {
  testWidgets('LUCIDE App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PrismaApp());
    expect(find.text('LUCIDE'), findsOneWidget);
  });
}
