import 'package:flutter/material.dart';
import 'package:signal_ui/signal_ui.dart';

void main() => runApp(const Catalog());

class Catalog extends StatefulWidget {
  const Catalog({
    super.key,
    this.initial = (mode: SignalMode.original, fx: true),
  });
  final SignalStyle initial;
  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  late SignalStyle style = widget.initial;
  int level = 50;
  void change(SignalStyle next) => setState(() => style = next);

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: style.mode.theme,
    themeAnimationDuration: Duration.zero,
    builder: (context, child) => SignalScreen(
      style: style,
      onChanged: change,
      child: SignalEffects(enabled: style.fx, child: child!),
    ),
    home: Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(20),
              children: [
                const SignalHeading(title: 'Signal UI', mark: '01'),
                SignalControls(value: style, onChanged: change),
                const SizedBox(height: 16),
                SignalPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SignalReadout(label: 'Загрузка', value: '$level %'),
                      SignalMeter(value: level / 100, label: 'Загрузка'),
                      const SizedBox(height: 16),
                      SignalOptions<int>(
                        items: const {25: '25 %', 50: '50 %', 100: '100 %'},
                        value: level,
                        onChanged: (v) => setState(() => level = v),
                      ),
                      const SizedBox(height: 16),
                      Builder(
                        builder: (ctx) => FilledButton(
                          onPressed: () => showDialog<void>(
                            context: ctx,
                            builder: (dialog) => SignalDialog(
                              title: 'Параметры',
                              content: const SignalField(
                                label: 'Название',
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Проект',
                                  ),
                                ),
                              ),
                              actions: [
                                SignalDialogAction(
                                  'Закрыть',
                                  primary: true,
                                  onPressed: () => Navigator.pop(dialog),
                                ),
                              ],
                            ),
                          ),
                          child: const Text('Открыть диалог'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
