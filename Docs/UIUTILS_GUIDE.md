# 📖 UIUtils Guide — InGermany

Этот документ описывает утилиты и компоненты из папки `UIUtils/`, их назначение и примеры использования. Он нужен для поддержки дизайн-системы (DS), единообразия UI и адаптивности.

> **Актуальность:** документ сверен с текущим деревом проекта (`Docs/project_tree.md`).  
> **Дата актуализации:** 2026-12-08 (в рамках `chore/docs-code-sync`).

---

## 🎨 Design System (DS)

### `DesignSystem/DS.swift`
**Назначение:** Токены дизайн-системы — единый источник правды для отступов, радиусов, типографики, цветов, теней и анимаций.
**Использование:**
- Все экраны и карточки (вместо «магических чисел»).
- `DS.Spacing`, `DS.Radius`, `DS.Typography`, `DS.Color`, `DS.Elevation`, `DS.Interaction`, `DS.Motion`.

### `DesignSystem/CardContainerStyle.swift`
**Назначение:** Модификатор `cardContainer` для премиальной поверхности карточек (тонкая обводка + двойная тень + опциональный материал).
**Использование:**
- `HomeView`, `CategoriesView`, `FavoritesView`, `SearchView`, `ArticleDetailView` и др.
- Заменяет устаревшие `Theme.sectionCardStyle`, `applyCardStyle`, `cardStyle/lightCardStyle`.

---

## 🎨 Стили и цвета

### `Theme.swift`
**Назначение:** Базовые цвета, градиенты, отступы, тени (legacy, но совместим с DS).
**Использование:**
- Фолбэки и совместимость; новые компоненты должны использовать `DS`.

### `Color+Hex.swift`
**Назначение:** Инициализация `Color` из HEX-строки.
**Использование:**
- Категории (`CategoriesView`) с цветами из JSON.
- Темизация через HEX.

### `CardImageStyle.swift`
**Назначение:** Стиль отображения изображений внутри карточек.
**Использование:**
- `ArticleCardView`, `ArticleDetailView`.

### `RoundedCorner.swift`
**Назначение:** Скругление только выбранных углов.
**Использование:**
- Карточки, баннеры, кастомный дизайн в списках.

---

## ⚡️ Анимации и интерактивность

### `Animations.swift`
**Назначение:** Набор стандартных анимаций и переходов.
**Использование:**
- `scaleOnAppear`, `pressAnimation`, `slideInAnimation` (совместимо с `DS.Motion`).

### `ScaleOnTap.swift`
**Назначение:** Анимация кнопок и карточек при нажатии.
**Использование:**
- Кнопки «Избранное», «PDF», «Сбросить»; карточки на `HomeView`.

### `ShakeEffect.swift`
**Назначение:** Анимация ошибки («тряска»).
**Использование:**
- `SearchView` при пустом запросе; формы в будущем.

### `ShimmerEffect.swift`
**Назначение:** Эффект скелетона при загрузке.
**Использование:**
- `HomeView`, `SearchView`, `PDFLibraryView` (fallback для превью).

---

## 📐 Адаптивность и размеры

### `CardSize.swift`
**Назначение:** Расчёт размеров карточек в зависимости от экрана.
**Использование:**
- `HomeView`, `FavoritesView`; адаптивный UI для iPhone/iPad.

### `Environment+ScreenSize.swift`
**Назначение:** Передача `screenSize` через `Environment`.
**Использование:**
- Динамическая вёрстка в карточках; поддержка адаптивного дизайна.

---

## 🛠 Утилиты и прогресс

### `ProgressBar.swift`
**Назначение:** Прогресс-бар для чтения или загрузки.
**Использование:**
- Прогресс чтения в `ArticleDetailView`; индикаторы загрузки.

### `ReadingProgressHelper.swift`
**Назначение:** Утилита для прогресса чтения (цвета, статусы, view).
**Использование:**
- `ReadingProgressBar`, `CircularReadingProgress`, `ArticleDetailView`.

### `PDFThumbnailGenerator.swift`
**Назначение:** Генерация превью (thumbnails) для PDF-документов.
**Использование:**
- `PDFLibraryView` (превью карточек, shimmer-fallback).

### `NSWindow+SwiftUI.swift`
**Назначение:** Мост для работы со `NSWindow` в SwiftUI (macOS-таргет / превью).
**Использование:**
- macOS CMS / превью-окна (не в основном iOS-флоу).

---

## ♿️ Доступность

### `Accessibility+Extensions.swift`
**Назначение:** Утилиты для VoiceOver (labels, traits, hints).
**Использование:**
- Кнопки в `FavoritesView`, `SettingsView`; изображения в `ArticleDetailView`.
- Поддержка Dynamic Type и Reduce Motion.

---

## 🎯 Итоговое покрытие

- 🎨 Дизайн-система: `DS`, `CardContainerStyle`, `Theme`, `Color+Hex`, `RoundedCorner`.
- ⚡️ Анимации: `Animations`, `ScaleOnTap`, `ShakeEffect`, `ShimmerEffect`.
- 📐 Адаптивность: `CardSize`, `Environment+ScreenSize`.
- 🛠 Утилиты: `ProgressBar`, `ReadingProgressHelper`, `PDFThumbnailGenerator`, `NSWindow+SwiftUI`.
- ♿️ Доступность: `Accessibility+Extensions`.

---

## 🛠 Рекомендации на будущее

- Использовать **DS-токены** вместо «магических чисел» во всех новых компонентах.
- Применять **`cardContainer`** как единственный источник стиля карточек.
- Использовать **`ShimmerEffect`** везде, где возможна задержка загрузки.
- Добавлять **`ShakeEffect`** для обратной связи при ошибках.
- Делать **`ScaleOnTap`** / `.cardPressFeedback()` дефолтным для интерактивных элементов.
- Активно использовать **`Accessibility+Extensions`** — VoiceOver, Dynamic Type, Reduce Motion, контрастность.
