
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
```

#### 🔧 Dev зависимости

```yaml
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
```

## 🚀 Инструкция по сборке и запуску

### 1. Подготовка окружения

Убедитесь, что у вас установлен Flutter версии 3.35.5:

```bash
flutter --version
```

### 2. Клонирование и настройка

```bash
# Клонирование репозитория
git clone https://github.com/Serchyk/SA-Rick-and-Morty-Characters-List
cd SA-Rick-and-Morty-Characters-List

# Установка зависимостей
flutter pub get
```

### 3. Генерация кода

```bash
# Генерация моделей и API клиентов
flutter pub run build_runner build --delete-conflicting-outputs

# Генерация файлов локализации
flutter pub run intl_utils:generate
```

### 4. Запуск приложения

```bash
# Запуск в режиме разработки
flutter run

# Запуск на конкретном устройстве
flutter run -d android
flutter run -d ios

# Сборка релизной версии
flutter build apk --release
flutter build ios --release
```


## 🏗 Архитектура проекта

### Структура проекта

```
SA-Rick-and-Morty-Characters-List/
├── 📱 android/                 # Android специфичные файлы
├── 📱 ios/                    # iOS специфичные файлы
├── 📁 lib/
│   ├── 🚀 app/                # Инициализация приложения
│   │   ├── ramcl_app.dart     # Главный виджет приложения
│   │   └── main.dart          # Точка входа
│   │
│   ├── ⚙️ core/               # Ядро приложения
│   │   ├── di/                # Dependency Injection
│   │   │   └── di.dart        # Настройка зависимостей
│   │   ├── utils/             # Утилиты
│   │   │   └── core_utils.dart
│   │   └── helpers/           # Вспомогательные классы
│   │
│   ├️ 💾 data/                # Data Layer
│   │   ├── api/               # API клиенты и модели
│   │   │   └── characters/
│   │   │       ├── characters_api.dart
│   │   │       └── models/    # Модели ответов API
│   │   ├── repositories/      # Репозитории
│   │   │   └── characters_repository.dart
│   │   ├── services/          # Сервисы данных
│   │   │   └── storage/
│   │   │       └── storage_service.dart
│   │   └── utils/             # Утилиты данных
│   │       └── favorite_sort_type.dart
│   │
│   ├── 🧠 domain/             # Domain Layer
│   │   ├── controllers/       # Контроллеры
│   │   │   ├── characters/
│   │   │   │   └── characters_controller.dart
│   │   │   ├── favorite/
│   │   │   │   └── favorite_controller.dart
│   │   │   └── theme/
│   │   │       └── theme_controller.dart
│   │   └── models/            # Бизнес-модели
│   │
│   ├── 🎨 presentation/       # Presentation Layer
│   │   ├── navigation/        # Навигация
│   │   │   └── app_router.dart
│   │   ├── ui_kit/            # UI компоненты и темы
│   │   │   ├── theme/
│   │   │   │   ├── app_color.dart
│   │   │   │   ├── app_theme.dart
│   │   │   │   ├── app_theme_data.dart
│   │   │   │   └── app_text_theme.dart
│   │   │   └── widgets/       # Базовые виджеты
│   │   ├── widgets/           # Виджеты приложения
│   │   │   ├── characters/    # Виджеты персонажей
│   │   │   │   ├── character_card.dart
│   │   │   │   ├── character_grid.dart
│   │   │   │   ├── favorite_button.dart
│   │   │   │   └── status_indicator.dart
│   │   │   └── common/        # Общие виджеты
│   │   │       ├── empty_state.dart
│   │   │       ├── error_widget.dart
│   │   │       └── loading_indicator.dart
│   │   └── pages/             # Экраны приложения
│   │       ├── characters_screen.dart
│   │       └── favorite_screen.dart
│   │
│   ├── 🌍 l10n/               # Файлы локализации
│   │   ├── intl_ru.arb
│   │   └── intl_en.arb
│   │
│   └── 🔧 generated/          # Сгенерированный код
│       └── l10n.dart
│
└── 📄 pubspec.yaml           # Конфигурация зависимостей
```

### Слои архитектуры

| Слой | Назначение | Ключевые компоненты |
|------|------------|---------------------|
| **🎨 Presentation** | UI и взаимодействие с пользователем | Экраны, виджеты, навигация |
| **🧠 Domain** | Бизнес-логика и управление состоянием | Контроллеры, модели |
| **💾 Data** | Работа с данными и внешними сервисами | API, репозитории, хранилище |
| **⚙️ Core** | Общие утилиты и инфраструктура | DI, хелперы, утилиты |

### Ключевые модули

- **🚀 App** - Инициализация и конфигурация приложения
- **🌍 L10n** - Локализация и международная поддержка
- **🔧 Generated** - Автоматически сгенерированный код

Проект следует принципам **чистой архитектуры** с четким разделением ответственности между слоями.

## 🌍 Локализация

Проект поддерживает два языка:

| Язык | Файл | Статус |
|------|------|---------|
| 🇷🇺 Русский | `intl_ru.arb` | Основной |
| 🇺🇸 Английский | `intl_en.arb` | Полная поддержка |

### Добавление нового языка:

1. Создайте файл `lib/l10n/intl_<код_языка>.arb`
2. Добавьте все необходимые переводы
3. Выполните команду генерации:
   ```bash
   flutter pub run intl_utils:generate
   ```

## 🎨 Темы и дизайн

Приложение использует кастомную цветовую палитру, вдохновленную вселенной Рика и Морти:

| Цвет | HEX | Название | Использование |
|------|-----|----------|---------------|
| 🔵 | `#00B5CC` | **Rick Blue** | Основной цвет, акценты, кнопки |
| 🟡 | `#FFD166` | **Morty Yellow** | Вторичный цвет, избранное, акценты |
| 🟢 | `#48BB78` | **Portal Green** | Статус "Alive", успешные действия |
| 🟣 | `#805AD5` | **Space Purple** | Дополнительные элементы UI |
| 🔴 | `#E53E3E` | **Beth Red** | Ошибки, статус "Dead" |
| 🟠 | `#DD6B20` | **Jerry Orange** | Предупреждения, процесс загрузки |
| 💖 | `#ED64A6` | **Summer Pink** | Декоративные элементы |
| 🟩 | `#38A169` | **Alien Green** | Дополнительные статусы |

## 📱 Особенности реализации

- ✅ **Чистая архитектура** с разделением на слои
- ✅ **State management** с GetX
- ✅ **Локализация** с поддержкой RTL
- ✅ **Адаптивный дизайн** с flutter_screenutil
- ✅ **Кэширование** изображений и данных
- ✅ **Темная/светлая тема** с плавными переходами
- ✅ **Пагинация** и бесконечный скролл
- ✅ **Pull-to-refresh** для обновления данных
- ✅ **Локальное хранилище** для избранного

## 📄 Лицензия

Этот проект распространяется под лицензией MIT.

## 👨‍💻 Разработчик

<div align="center">

**Sergey Andreev**

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Serchyk)

</div>

---

<div align="center">

*Приложение создано с использованием Flutter и лучших практик разработки.*  
**Wubba Lubba Dub Dub!** 🚀

</div>