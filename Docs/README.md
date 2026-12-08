
```markdown
# 🇩🇪 InGermany — iOS Справочник для экспатов

<div align="center">

![Swift](https://img.shields.io/badge/Swift-6.0-F05138.svg)
![Platform](https://img.shields.io/badge/iOS-17+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Architecture](https://img.shields.io/badge/architecture-MVVM%20%2B%20DI%20%2B%20Structured%20Concurrency-orange.svg)
![Tests](https://img.shields.io/badge/tests-300%2B%20%7C%20TSAN%20clean-brightgreen.svg)

**Мультиязычное iOS-приложение для жизни в Германии**

[Скриншоты](#скриншоты) • [Функции](#функции) • [Архитектура](#архитектура) • [Установка](#установка)

</div>

---

## 📱 О приложении

InGermany — это всесторонний справочник для экспатов, помогающий адаптироваться в Германии. Приложение предлагает статьи, справочники, карты, полезные инструменты и персонализированные функции.

**Основные цели:**
- Помощь в адаптации через структурированный контент
- Поддержка 7 языков (RU, EN, DE, TJ, FA, AR, UK)
- Офлайн-доступ ко всей информации (offline-first)
- Персонализированный опыт (избранное, история, прогресс чтения, статистика)

---

## ✨ Функции

### 📖 Контент
- 17+ подробных статей по категориям (Ведомства, Документы, Чеклисты, Виза, Досуг, Ресурсы и др.)
- Структурированный контент с изображениями и PDF
- Markdown-разметка в статьях

### 🌍 Мультиязычность
- Поддержка 7 языков через Apple Native Localization (`String(localized:)` + `Localizable.xcstrings`) *(частично: `LocalizationManager` всё ещё в production, миграция в процессе)*
- Автоматическое определение языка устройства
- Ручной выбор языка в настройках

### 🎯 Персонализация
- **Избранное** — сохраняйте важные статьи
- **История чтения** — отслеживайте прогресс
- **Рейтинг статей** — оценивайте полезность
- **Статистика** — анализируйте время чтения

### 🗺️ Инструменты
- **Карта** — полезные локации в Германии
- **PDF библиотека** — важные документы с превью
- **Случайная статья** — открывайте новое

### ⚙️ Настройки
- Тёмная/светлая тема
- Размер текста (80%–150%)
- Относительные даты
- Сброс статистики
- Debug-раздел (только для DEBUG-сборок)

---

## 📸 Скриншоты

| Главная | Категории | Поиск | Карта |
|---------|-----------|-------|-------|
| ![Home](Docs/screenshots/home.png) | ![Categories](Docs/screenshots/categoriesView.png) | ![Search](Docs/screenshots/SearchView.png) | ![Map](Docs/screenshots/map.png) |

| Настройки | PDF | Детали | Избранное |
|-----------|-----|--------|-----------|
| ![Settings](Docs/screenshots/settings.png) | ![PDF](Docs/screenshots/detail.png) | ![Detail](Docs/screenshots/articlesByCategoryView.png) | ![Favorites](Docs/screenshots/FavoritesView.png) |

---

## 🛠️ Технологии

- **Язык:** Swift 6 (Swift 6 Ready, полная MainActor-изоляция там, где требуется)
- **Платформа:** iOS 17.0+
- **Архитектура:** MVVM + Repository + Dependency Injection (Composition Root)
- **DI:** `AppContainer` — единственный composition root, без `.shared` в production-графе
- **Concurrency:** Structured concurrency (async/await, Task, withTaskGroup); `Task.detached` запрещён; actor-isolated `DataService` и `CacheService`
- **Сеть:** `NetworkService` с retry/backoff, cancellation-aware, strict in-flight deduplication
- **Хранение:** UserDefaults (`@AppStorage`), File System, Bundle, `DefaultsStore` (async variants)
- **Локализация:** Xcode String Catalogs (`Localizable.xcstrings`) + `String(localized:)`
- **Тестирование:** XCTest — 300+ unit-тестов, Thread Sanitizer (TSAN) clean под stress-нагрузкой
- **Observability:** DI-based `NetworkMetricsCollecting`, DEBUG-only overlay (Phase 1)

---

## 🚀 Установка

### Для пользователей
1. Скачайте из App Store (скоро)
2. Или соберите из исходного кода

### Для разработчиков
```bash
# 1. Клонируйте репозиторий
git clone https://github.com/UmedTJK/InGermany.git

# 2. Откройте проект
open InGermany.xcodeproj

# 3. Выберите схему 'InGermany'
# 4. Запустите на симуляторе или устройстве
```

**Требования:**
- Xcode 16.0+
- iOS 17.0+
- macOS 14.0+ (для разработки)

---

## 🏗️ Архитектура

Приложение построено на современных архитектурных принципах:

```
📁 Core/           # Точка входа, AppContainer, Observability, LocalizationSettings
📁 Managers/       # Observable state (Settings, Favorites, Rating, ReadingStats, TextSize)
📁 Models/         # Модели данных (Article, Category, Location, ReadingStats, ...)
📁 ViewModels/     # Бизнес-логика экранов (MVVM)
📁 Views/          # SwiftUI экраны, секции и компоненты
📁 Services/       # DataService (actor), NetworkService, CacheService, DefaultsStore
📁 Protocols/      # Контракты для DI и тестирования
📁 Repositories/   # ArticlesRepositoryImpl, CategoriesRepositoryImpl
📁 UIUtils/        # Design System (DS), стили, анимации, accessibility
📁 Formatters/     # Форматирование дат и времени чтения
📁 Resources/      # JSON-данные, PDF, локализованные изображения
📁 Packages/       # SharedKit / ArticleKit (legacy/experimental)
📁 Docs/           # Документация
```

**Ключевые принципы:**
- `AppContainer` — единственный composition root. Никаких `.shared` в production-графе.
- Явная инъекция зависимостей через инициализаторы; ViewModels зависят только от протоколов.
- Чёткое разделение слоёв: Presentation → Domain (Protocols) → Data (Concrete).
- Structured concurrency: никаких `Task.detached`, никаких пустых `catch {}`.
- Offline-first: Bundle → File Cache → Network (async refresh).
- Тестируемость by construction: каждый тест собирает зависимости явно.

**Полная спецификация:** [`Docs/ARCHITECTURE.md`](Docs/ARCHITECTURE.md) (v2.3).  
**AI-контекст:** [`Docs/AI_CONTEXT.md`](Docs/AI_CONTEXT.md).  
**Граф зависимостей:** [`Docs/DI_GRAPH.md`](Docs/DI_GRAPH.md).

### ⚙️ Настройки
Все пользовательские настройки управляются через `SettingsManager` (единый источник истины для темы, языка и отображения). Локализация — через Apple Native Localization.

---

## 🧪 Тестирование

- **Unit-тесты:** 300+ (Models, ViewModels, Managers, Services, Helpers).
- **Concurrency:** TSAN clean под stress-нагрузкой; детерминированные тесты на retry/backoff/dedupe/cancellation.
- **Test Plans:** `.xctestplan` с TSAN-диагностикой.

---

## 📚 Документация

- [`Docs/ARCHITECTURE.md`](Docs/ARCHITECTURE.md) — единственный источник правды по архитектуре (v2.3)
- [`Docs/AI_CONTEXT.md`](Docs/AI_CONTEXT.md) — актуальный AI-контекст
- [`Docs/DI_GRAPH.md`](Docs/DI_GRAPH.md) — граф зависимостей и concurrency-модель
- [`Docs/CHANGELOG.md`](Docs/CHANGELOG.md) — история изменений
- [`Docs/next_steps.md`](Docs/next_steps.md) — roadmap
- [`Docs/UIUTILS_GUIDE.md`](Docs/UIUTILS_GUIDE.md) — гид по UIUtils
- [`Docs/CLEAN_CODE_CHECKLIST.md`](Docs/CLEAN_CODE_CHECKLIST.md) — чеклист качества
- [`Docs/_archive/ARTICLE_EDITOR_ROADMAP.md`](Docs/_archive/ARTICLE_EDITOR_ROADMAP.md) — roadmap редактора (архив, заморожен)
- [`Docs/_archive/`](Docs/_archive/) — исторические документы

---

## 🎯 Roadmap

Актуальный план: [`Docs/next_steps.md`](Docs/next_steps.md).

**Ближайшие шаги:**
- F5 Phase 2: latency & duration metrics
- F6: performance profiling
- UI-тесты и snapshot-тесты
- SwiftData/CoreData для избранного и истории
- CI/CD (GitHub Actions)

---

## 🤝 Участие в разработке

Мы приветствуем contributions!

1. Форкните репозиторий
2. Создайте ветку для вашей фичи (`feature/amazing-feature`)
3. Делайте коммиты с Conventional Commits
4. Откройте Pull Request

Стиль кода: SwiftLint.

---

## 📄 Лицензия

Этот проект лицензирован под MIT License — смотрите файл `LICENSE`.

---

## 👨‍💻 Автор

Umed Sabzaev

- GitHub: [@UmedTJK](https://github.com/UmedTJK)
- LinkedIn: Umed Sabzaev
- Email: umedsbz@gmail.com

---

## 🌟 Поддержка проекта

- ⭐ Поставьте звезду на GitHub
- 🐛 Сообщайте о багах через Issues
- 💡 Предлагайте фичи через Discussions
- 📢 Расскажите друзьям о приложении

<div align="center">

Сделано с ❤️ для экспатов в Германии

</div>
```

-
