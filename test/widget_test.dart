import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/app/zyro_app.dart';

void main() {
  testWidgets('Zyro app opens the onboarding flow', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ZyroApp()));
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Zyro'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
  });
}
