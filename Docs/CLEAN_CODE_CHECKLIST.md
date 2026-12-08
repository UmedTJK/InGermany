# 🧹 Clean Code Checklist — InGermany

Этот чеклист помогает поддерживать проект в порядке.  
Он описывает **целевое состояние** (best practices), а не текущий статус.  
Актуальность: сверен с `Docs/ARCHITECTURE.md` v2.3 (2026-02-22).

> **Легенда:** `[+]` — выполнено · `[ ]` — цель / в работе

---

## 🔹 Базовая гигиена
- [+] SwiftLint подключен (стиль, длина строк, формат)
- [+] Файлы и классы названы осмысленно (`FavoritesManager`, `ArticleCardView`)
- [+] Методы короткие (до 40 строк, большие дробим)
- [+] Нет дублирования кода (общие функции вынесены в `Utils` / `Formatters` / `LocalizationSettings`)

---

## 🔹 Архитектура
- [+] Views отвечают только за UI (без бизнес-логики)
- [+] Сервисы и менеджеры изолированы (`DataService`, `NetworkService`, `CacheService`, `FavoritesManager`)
- [+] DI через `AppContainer` — единственный composition root
- [+] Нет `.shared` в production-графе (цель: `ReadingHistoryManager` / `DefaultCategoriesRepository.shared` — legacy, не в DI-графе)
- [+] `EnvironmentObject` — только для UI-global state (`LocalizationSettings`, `TextSizeManager`)
- [+] `State`/`ObservedObject` — только для локального состояния (поиск, фильтры)
- [+] Толстые View разделены (секции: `FavoritesSection`, `CategorySection`, `AllArticlesSection`, `RecentlyReadSection`, `UsefulToolsSection`)
- [+] Structured concurrency: никаких `Task.detached`, никаких пустых `catch {}`
- [+] `DataService` actor-isolated; `NetworkService` — retry + cancellation-aware backoff + strict in-flight dedup

---

## 🔹 Локализация и UI
- [+] Apple Native Localization: `String(localized:)` + `Localizable.xcstrings` *(частично — см. `ARCHITECTURE.md` v2.3 §13)*
- [+] Все TabView заголовки локализованы
- [+] Компоненты UI переиспользуемые (`ArticleCardView`, `FavoriteCard`, `RecentArticleCard`, `SectionHeader`, `TagChip`)
- [+] Нет захардкоженного текста в UI
- [+] Design System: `DS`-токены + `cardContainer` вместо «магических чисел»
- [+] Accessibility: VoiceOver, Dynamic Type, Reduce Motion, hit targets ≥ 44pt

---

## 🔹 Тестируемость
- [+] Юнит-тесты для `FavoritesManager`, `RatingManager`, `ReadingStatsManager`, `TextSizeManager`
- [+] Юнит-тесты для `DataService` (offline-first, refresh dedup, cancellation)
- [+] Юнит-тесты для `NetworkService` (retry, backoff, dedup, cancellation)
- [+] TSAN clean под stress-нагрузкой
- [ ] UI-тесты (HomeView / SearchView)
- [ ] Snapshot-тесты (HomeView, SearchView, ArticleDetailView)

---

## 🔹 Git и релизы
- [+] Conventional Commits (`feat`, `fix`, `chore`, `docs`)
- [+] `CHANGELOG.md` обновляется на каждый релиз
- [+] Теги для каждой версии (`v1.8.4`, `v0.3.1-apple-localization`, `v0.3.0-f4-stabilization`)
- [+] Ветки `feature/` для новых функций, merge через Pull Request

---

## 🔹 Документация и комментарии
- [+] У публичных классов и методов есть `///` doc-комментарии
- [+] В `README.md` кратко описаны структура и запуск проекта
- [+] Все изменения отражаются в `AI_CONTEXT.md`
- [+] В коде нет закомментированного «мёртвого» кода

---

## 🔹 Стиль и практики Swift
- [+] Нет `force unwrap` (`!`) и `try!` без крайней необходимости
- [+] Используются `async/await`, а не completion handlers (где возможно)
- [+] Названия переменных и функций следуют Swift API Design Guidelines
- [+] Все числа и строки вынесены в константы или `enum` / `DS`-токены

---

## 🔹 CI/CD и качество (план)
- [ ] Сборка проверяется через GitHub Actions (`swift build`)
- [ ] Линтер и тесты запускаются автоматически при Pull Request
- [ ] Добавлены бейджи статуса CI в `README.md`
- [ ] Есть git hook на локальный запуск `swiftlint` перед коммитом (есть `Docs/hooks/pre-push.template`)

---

## 🔹 Observability (Phase 1 — done)
- [+] DI-based `NetworkMetricsCollecting` (actor-based)
- [+] Метрики: source hits (bundle/file/network), retry scheduling/exhaustion, dedupe hits, cancellation, refresh success/failure
- [+] DEBUG-only snapshot logging on launch
- [+] Metrics не влияют на Release-сборку
- [ ] Phase 2: latency/duration metrics (p95/p99)
- [ ] Phase 3: stress/load metrics (concurrent in-flight tasks, refresh storms)

---

📌 **Рекомендация:** начни с 3 простых шагов — SwiftLint, Apple-локализация в одном месте (`Localizable.xcstrings`), разделение `HomeView` на секции. Это сразу повысит качество кода.
