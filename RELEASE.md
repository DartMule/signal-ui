# Публикация

Версии пакетов независимы от приложений и друг от друга. Для каждой используйте SemVer.
Изменение общей темы может потребовать выпуска обоих пакетов.

## Однократная настройка владельцем

* В packages/signal_ui выполните `flutter pub publish --dry-run`, затем `flutter pub publish` под аккаунтом владельца. Для [автопубликации pub.dev](https://dart.dev/tools/pub/automated-publishing) в настройках signal_ui выберите GitHub Actions, DartMule/signal-ui и шаблон `flutter-v{{version}}`.
* В packages/signal-react проверьте доступ к @soyjanks через npm, выполните `npm ci && npm test && npm pack --dry-run`. Для первого выпуска выполните `npm publish --access public`. В [Trusted Publishers](https://docs.npmjs.com/trusted-publishers/) укажите GitHub Actions, DartMule/signal-ui и файл `release.yml`.
* Ограничьте создание тегов выпуска ответственными за публикацию. Постоянные токены реестров в репозитории не нужны.

## Следующие версии

1. Обновите CHANGELOG.md пакета и version в pubspec.yaml или выполните `npm version patch --no-git-tag-version` для исправления в React. Проверьте изменения и отправьте их в main.
2. Создайте и отправьте только нужный тег на проверенном коммите, например `flutter-v0.1.1` или `react-v0.3.2`. Повторно публиковать первую версию не нужно.
3. [GitHub Actions](.github/workflows/release.yml) проверит генерацию, тесты, эталоны и упаковку. Тег должен совпасть с версией. Только соответствующая платформа получит временные права OIDC.
4. После появления пакетов в реестрах используйте `flutter pub add signal_ui` или `npm install @soyjanks/signal-ui`.
