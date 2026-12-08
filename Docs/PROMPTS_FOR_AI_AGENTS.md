# PROMPTS_FOR_AI_AGENTS.md — InGermany (iOS)

Промпты для ИИ-агентов. **Актуально на:** 2026-12-08.
Перед работой агент обязан прочитать **`Docs/AI_CONTEXT.md`** и **`Docs/ARCHITECTURE.md`** (v2.3).

---

## 0) Контекст проекта (кратко)

- **Проект:** InGermany (iOS, SwiftUI, iOS 17+), showcase-приложение.
- **Текущая версия:** v0.3.1 (Apple Localization — **частично**; Settings/TabView redesign; 14 категорий, 17 статей).
- **Архитектура:** MVVM + Repository + **Actor data layer** (`DataService`, `CacheService`) + DI через **`Core/AppContainer.swift`** (composition root) + structured concurrency.
- **Локализация:** Apple Native (`String(localized:)` + `Core/Localizable.xcstrings`) — **частично** (3 вхождения); основной путь — legacy `LocalizationManager` из `Packages/SharedKit` (всё ещё в production, миграция не завершена).
- **DI:** `.shared` — legacy (`ReadingHistoryManager`, `DefaultCategoriesRepository`), **0 использований** в production graph.
- **Сеть:** `Services/Network/NetworkService.swift` (retry + cancellation-aware backoff + strict in-flight dedup).
- **DEBUG overlay метрик:** `Views/NetworkMetricsDebugView.swift` — **отсутствует** (⚠️, см. `Docs/DI_GRAPH.md`).

**Не доверять** историческим утверждениям в `Docs/_archive/` — это архив.

---

## 1) Ограничения (жёсткие)

- ❌ Не трогать `Docs/_archive/` — историческое.
- ❌ Не трогать `Packages/SharedKit/` без явного согласования.
- ❌ Не менять `InGermany.xcodeproj/project.pbxproj` вручную (только Xcode / `xcodegen`, если есть).
- ❌ Не вводить новые зависимости (SPM/CocoaPods) без согласования.
- ❌ Не делать `git push` — только по **явному** запросу пользователя.
- ❌ Не переименовывать/не удалять файлы, если не указано.
- ✅ Каждый шаг — **атомарный коммит**, Conventional Commits.
- ✅ После каждого шага — `git status` + `git diff --stat`, ждать «ок».
- ✅ Если факт не сходится с реальностью — **запросить команду** (`grep`/`find`/`sed`), не догадываться.

---

## 2) Git-цикл (актуальный)

1. Убедиться, что дерево чистое: `git status -sb`.
2. Ветка от `main`: `git checkout main && git pull --ff-only && git checkout -b <type>/<scope>`.
   - Примеры: `docs/actualize-secondary`, `refactor/localization-apple-native`, `chore/update-project-tree-script`.
3. Изменения → `git add <files>` → `git commit -m "<type>(<scope>): <описание>"`.
   - Типы: `feat`, `fix`, `docs`, `refactor`, `style`, `test`, `chore`.
   - Scope — модуль: `home`, `favorites`, `network`, `docs`, `scripts`, `architecture`.
   - Сообщение ≤ 72 символов, без точки в конце.
4. **Push / PR** — только по запросу пользователя. Прямой `merge` в `main` **не делать**.
5. Релиз — отдельным процессом (тег + `CHANGELOG.md`), не в рамках обычной задачи.

---

## 3) Шаблоны промптов

### Вариант 1 — короткий (для мелких правок)
Задача: [ОПИСАНИЕ].

Контекст: прочитай Docs/AI_CONTEXT.md и Docs/ARCHITECTURE.md (v2.3).
Соблюдай ограничения из Docs/PROMPTS_FOR_AI_AGENTS.md §1.

Действия:

Запроси git status -sb, git log --oneline -5 (я пришлю вывод).

Скажи, какие файлы нужны (или дай команды sed/grep).

Дай точные правки (diff / Python-скрипт / новый файл).

После применения — git diff --stat, жди «ок».

Коммит: git commit -m "<type>(<scope>): <описание>".

Не делай git push.

text

### Вариант 2 — структурированный (для фичи/рефакторинга)
Проект: InGermany (iOS SwiftUI), v0.3.1.
Контекст: Docs/AI_CONTEXT.md + Docs/ARCHITECTURE.md (v2.3).

Задача: [ОПИСАНИЕ ФИЧИ].

Шаги:

🔍 Анализ — сверься с AI_CONTEXT.md / ARCHITECTURE.md.

📊 Диагностика — запроси git status -sb, git log --oneline -5.

📁 Файлы — перечисли, что менять; если нужно — запроси sed/grep.

🛠 Реализация — дай точные правки (diff / Python-скрипт / полный файл).

✅ Проверка — git diff --stat, жди «ок».

📦 Коммит — <type>(<scope>): <описание> (атомарно).

Ограничения: см. §1 (не _archive/, не SharedKit, не pbxproj, не push).
Результат: готовый diff + команда коммита. Без «догадок» — только факты из команд.

text

### Вариант 3 — для крупной задачи (отдельная ветка)
Проект: InGermany, v0.3.1.
Тип: [refactor / feat / docs].
Ветка: <type>/<scope> (от main).

Контекст: Docs/AI_CONTEXT.md, Docs/ARCHITECTURE.md (v2.3), Docs/DI_GRAPH.md.

Задача: [ПОДРОБНОЕ ОПИСАНИЕ].

План:

Чтение фактов (sed/grep/find) — без домыслов.

Пошаговые атомарные правки (каждая — отдельный коммит).

После каждого шага — git diff --stat, «ок».

Финальная сверка: git diff --stat main...<branch>, grep-проверки.

Отчёт: коммиты, diff-статистика, «код не тронут» (если docs-only).

Ограничения: §1. git push — только по запросу.

text

---

## 4) Что агент **обязан** сделать

1. Прочитать `Docs/AI_CONTEXT.md` + `Docs/ARCHITECTURE.md` (v2.3).
2. Свериться с **фактами** (grep/sed/find), не с памятью.
3. Соблюдать §1 (ограничения) и §2 (git-цикл).
4. Давать **точные** правки (diff / Python-скрипт), а не «примерно».
5. После каждого шага — `git diff --stat` + «ок».
6. Коммиты — Conventional Commits, атомарно.

## 5) Чего агент **не делает**

- Не трогает `Docs/_archive/`, `Packages/SharedKit/`, `project.pbxproj`.
- Не делает `git push` без явного запроса.
- Не «додумывает» факты — запрашивает команды.
- Не смешивает несколько задач в один коммит.

---

**Актуальные ссылки:**
- Контекст: `Docs/AI_CONTEXT.md`
- Архитектура: `Docs/ARCHITECTURE.md` (v2.3)
- DI-граф: `Docs/DI_GRAPH.md`
- Чеклист: `Docs/CLEAN_CODE_CHECKLIST.md`
- Дерево: `Docs/project_tree.md`
