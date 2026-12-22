import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:signal_ui/signal_ui.dart';
import '../example/lib/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final font = FontLoader('packages/signal_ui/Oswald')
      ..addFont(rootBundle.load('fonts/Oswald.ttf'));
    await font.load();
  });

  testWidgets('Смена режима и FX независимы', (tester) async {
    await tester.pumpWidget(const Catalog());
    await tester.tap(find.text('Modern'));
    await tester.pumpAndSettle();
    expect(tester.widget<SignalScreen>(find.byType(SignalScreen)).style, (
      mode: SignalMode.modern,
      fx: true,
    ));
    await tester.tap(find.text('Эффекты FX'));
    await tester.pumpAndSettle();
    expect(tester.widget<SignalScreen>(find.byType(SignalScreen)).style, (
      mode: SignalMode.modern,
      fx: false,
    ));
  });

  for (final mode in SignalMode.values) {
    for (final fx in [true, false]) {
      testWidgets('${mode.name} FX $fx', (tester) async {
        await tester.pumpWidget(
          RepaintBoundary(
            key: const Key('screen'),
            child: Catalog(initial: (mode: mode, fx: fx)),
          ),
        );
        await tester.pumpAndSettle();
        await expectLater(
          find.byKey(const Key('screen')),
          matchesGoldenFile('goldens/${mode.name}-$fx.png'),
        );
        await tester.tap(find.text('25 %'));
        await tester.pumpAndSettle();
        expect(tester.widget<SignalMeter>(find.byType(SignalMeter)).value, .25);
      });
    }
  }
}
