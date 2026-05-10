import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/app/zyro_app.dart';

void main() {
  testWidgets('Zyro app renders the splash entry point', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ZyroApp()));

    expect(find.text('Zyro'), findsOneWidget);
  });
}
