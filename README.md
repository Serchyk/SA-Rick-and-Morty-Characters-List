# Rick and Morty Characters List

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.35.5-02569B?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?style=for-the-badge&logo=dart)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

</div>

## 📖 Описание проекта

Приложение для просмотра персонажей из вселенной **"Рик и Морти"**. Позволяет просматривать список персонажей, добавлять их в избранное, сортировать и искать нужных героев.

### 🚀 Основные функции

| Функция | Описание |
|---------|-----------|
| 📱 **Просмотр персонажей** | Полный список персонажей вселенной |
| ⭐ **Избранное** | Добавление и управление избранными персонажами |
| 🔍 **Фильтрация** | Быстрый поиск по имени и характеристикам |
| 🌙 **Темная тема** | Поддержка светлой и темной темы |
| 🌍 **Локализация** | Русский и английский языки |
| 📱 **Адаптивный дизайн** | Оптимизация для разных размеров экранов |

## 🛠 Технические требования

### Версии SDK

| Компонент | Версия |
|-----------|---------|
| **Flutter** | 3.35.5 |
| **Dart** | 3.9.2 |

### Зависимости проекта

#### 📦 Основные зависимости

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State management & DI
  get: ^4.6.6
  
  # Navigation
  go_router: ^14.6.3
  
  # Localization
  intl: ^0.20.2
  flutter_localizations:
    sdk: flutter
  
  # Network
  freezed_annotation: ^3.1.0
  json_annotation: ^4.9.0
  dio: ^5.7.0
  retrofit: ^4.7.3
  
  # Utils
  logger: ^2.4.0
  shared_preferences: ^2.3.5
  
  # UI
  cached_network_image: ^3.4.1
  shimmer: ^3.0.0
  flutter_screenutil: ^5.9.3
  
  
🔧 Dev зависимости
yaml
dev_dependencies:
  analyzer: ^8.2.0
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  build_runner: 2.9.0
  
  # Localization
  intl_utils: ^2.8.7
  
  # Network
  freezed: ^3.2.3
  json_serializable: ^6.11.1
  retrofit_generator: ^10.0.6
  
  
🚀 Инструкция по сборке и запуску
1. Подготовка окружения
Убедитесь, что у вас установлен Flutter версии 3.35.5:

bash
flutter --version
2. Клонирование и настройка
bash
# Клонирование репозитория
git clone <repository-url>
cd rickandmortycharacterslistsa

# Установка зависимостей
flutter pub get
3. Генерация кода
bash
# Генерация моделей и API клиентов
flutter pub run build_runner build --delete-conflicting-outputs

# Генерация файлов локализации
flutter pub run intl_utils:generate
4. Запуск приложения
bash
# Запуск в режиме разработки
flutter run

# Запуск на конкретном устройстве
flutter run -d android
flutter run -d ios

# Сборка релизной версии
flutter build apk --release
flutter build ios --release
5. Дополнительные команды
bash
# Анализ кода
flutter analyze

# Запуск тестов
flutter test

# Очистка проекта
flutter clean
🏗 Архитектура проекта
text
lib/
├── app/                    # Инициализация приложения
├── core/                   # Ядро приложения
│   ├── di/                # Dependency Injection
│   ├── utils/             # Утилиты
│   └── services/          # Сервисы
├── data/                  # Data layer
│   ├── api/              # API клиенты и модели
│   ├── repositories/      # Репозитории
│   └── services/         # Сервисы данных
├── domain/               # Domain layer
│   ├── models/          # Бизнес-модели
│   └── controllers/     # Контроллеры
├── presentation/         # Presentation layer
│   ├── navigation/      # Навигация
│   ├── ui_kit/          # UI компоненты и темы
│   ├── widgets/         # Виджеты
│   └── screens/         # Экраны
└── generated/           # Сгенерированный код
🌍 Локализация
Проект поддерживает два языка:

Язык	Файл	Статус
🇷🇺 Русский	intl_ru.arb	Основной
🇺🇸 Английский	intl_en.arb	Полная поддержка
Добавление нового языка:
Создайте файл lib/l10n/intl_<код_языка>.arb

Добавьте все необходимые переводы

Выполните команду генерации:

bash
flutter pub run intl_utils:generate


🎨 Темы и дизайн
Приложение использует кастомную цветовую палитру, вдохновленную вселенной Рика и Морти:

<div align="center">
Цвет	HEX	Использование
<div style="background:#00B5CC; width:20px; height:20px; border-radius:50%;"></div>	#00B5CC	Rick Blue - основной
<div style="background:#FFD166; width:20px; height:20px; border-radius:50%;"></div>	#FFD166	Morty Yellow - акцентный
<div style="background:#48BB78; width:20px; height:20px; border-radius:50%;"></div>	#48BB78	Portal Green - успех
<div style="background:#ED64A6; width:20px; height:20px; border-radius:50%;"></div>	#ED64A6	Summer Pink - элементы UI
</div>

📱 Особенности реализации
✅ Чистая архитектура с разделением на слои

✅ State management с GetX

✅ Локализация с поддержкой RTL

✅ Адаптивный дизайн с flutter_screenutil

✅ Кэширование изображений и данных

✅ Темная/светлая тема с плавными переходами

✅ Пагинация и бесконечный скролл

✅ Pull-to-refresh для обновления данных

✅ Локальное хранилище для избранного


📄 Лицензия
Этот проект распространяется под лицензией MIT.

👨‍💻 Разработчик
<div align="center">
Sergey Andreev

https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white
https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white

</div>
<div align="center">

<div align="center">
Приложение создано с использованием Flutter и лучших практик разработки.
Wubba Lubba Dub Dub! 🚀

</div> ```