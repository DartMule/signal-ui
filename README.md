# Signal UI

Компоненты для Flutter и React с общей палитрой, переключателем темы и отдельным режимом FX. Вдохновлены [Evangelion UI](https://www.ff.bio/ui/evangelion).

| Original | Modern | Mono |
|---|---|---|
| ![Original](packages/signal-react/goldens/Original-true.png) | ![Modern](packages/signal-react/goldens/Modern-true.png) | ![Mono](packages/signal-react/goldens/Mono-true.png) |

## Flutter

В `pubspec.yaml` укажите Git-зависимость. Для воспроизводимых сборок замените main на SHA проверенного коммита.

```yaml
dependencies:
  signal_ui:
    git:
      url: https://github.com/DartMule/signal-ui.git
      path: packages/signal_ui
      ref: main
```

Выполните `flutter pub get`. [Компоненты и подключение к MaterialApp](packages/signal_ui/README.md) · [Пример](packages/signal_ui/example/lib/main.dart)

Для запуска каталога из корня репозитория нужен Flutter 3.44.9 с поддержкой Web.

```sh
cd packages/signal_ui/example
flutter run -d chrome
```

## React

[Компоненты и пример с TypeScript](packages/signal-react/README.md) · [Каталог](packages/signal-react/demo.tsx)

```sh
cd packages/signal-react
npm ci
npm pack
npm run demo
```

Для работы без сервера выполните `npm run catalog` и откройте `catalog/index.html`. В GitHub Actions тот же каталог доступен в архиве `signal-ui-catalog`.

Откройте http://127.0.0.1:4179. Установите полученный архив в проекте с React 18 или 19 командой `npm install /path/to/soyjanks-signal-ui-0.3.1.tgz`. Импортируйте `@soyjanks/signal-ui/styles.css` один раз.

## Разработка

Цвета, скругления, шрифт заголовков и свечение заданы в [themes.json](packages/tokens/themes.json).
После правки запустите `node packages/tokens/generate.mjs` из корня и добавьте оба результата в тот же коммит. Потребителям генератор не нужен.
Настройки темы и FX хранит приложение.

Эталоны записаны на macOS. Запускайте команды из каталогов соответствующих пакетов.

| Пакет | Проверка | Обновление после проверки дизайна |
|---|---|---|
| Flutter | `flutter analyze` и `flutter test --concurrency=1` | `flutter test --concurrency=1 --update-goldens` |
| React | `npm ci`, `npm test`, `npx playwright install chromium --only-shell`, `npm run visual` | `npm run visual -- --update-snapshots` |

[Выпуск версий](RELEASE.md) · [MIT](LICENSE) · [Oswald, SIL OFL](packages/signal_ui/fonts/OFL.txt)
