# Дима Фурри — iOS

Xcode-проект для iPhone (минимум iOS 15.0), рассчитан на сборку неподписанного IPA для установки через TrollStore.

## Сборка
GitHub Actions → **Build Dima Furry TrollStore IPA** → **Run workflow**. После успешной сборки скачай artifact **DimaFurry-TrollStore-IPA**, извлеки IPA и открой его через TrollStore.

Игра использует Three.js с CDN, поэтому при первом запуске нужен интернет. Целевая сборка — iPhone XS / iOS 16.0.3. Физически на устройстве ещё не тестировалась.

Локально на macOS с Xcode: `./build_trollstore_ipa.sh`.
