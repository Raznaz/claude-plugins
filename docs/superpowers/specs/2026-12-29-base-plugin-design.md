# Плагин `base`: дизайн

## Зачем

Базовый набор скилов и хуков из `Raznaz/family-budget/.claude`, который ставится одной командой в любой проект. Репозиторий публичный.

## Цели

- Один маркетплейс `raznaz`, один плагин `base`.
- Скилы и хуки работают в любом проекте, без привязки к NestJS, Next, OpenSpec и путям `family-budget`.

## Не входит

- Скилы `openspec*`.
- `permissions` и `enabledPlugins` из `settings.json`.
- Изменения в репозитории `family-budget`.

## Варианты

- **Один плагин (выбран):** одна установка и одно обновление; набор включается только целиком.
- **Несколько плагинов по темам:** можно включать выборочно; больше манифестов и обслуживания.

## Структура

```text
.claude-plugin/marketplace.json
plugins/base/
  .claude-plugin/plugin.json
  skills/{git-commit,pr-create,write-tests,feature}/
  hooks/hooks.json
  scripts/
  README.md
README.md
```

Текущие `.claude-plugins/` и `plugins/{git-commit,pr-create}/` заменяются этой структурой (в них только манифест-черновик, заголовок README и пустые файлы). `version` не задаём: каждый коммит считается обновлением.

## Скилы

| Скил | Источник | Что меняется |
|---|---|---|
| `git-commit` | `~/.claude/skills/git-commit` | scopes берутся из `git log`; husky не предполагается |
| `pr-create` | `family-budget` | база — default-ветка репозитория; шаблон PR используется, если есть, иначе Changes / Notes / QA; без `ROADMAP.md` и OpenSpec |
| `write-tests` | `family-budget` | тестовый фреймворк, расположение тестов и команды берутся из проекта и его `CLAUDE.md`; установка зависимостей только после согласия |
| `feature` | `templates/feature.md` | скил с шаблоном задачи; без NestJS-ограничений |

Правило «без Claude-атрибуции» в `git-commit` и `pr-create` остаётся.

## Хуки

Пути идут через `${CLAUDE_PLUGIN_ROOT}`. Нужен `jq`; уведомления macOS на других системах пропускаются.

| Хук | Что меняется |
|---|---|
| `prompt-guard` | без изменений по логике |
| `webfetch-domain-guard` | для доменов из списка отвечает `allow`; в сообщении нет ссылок на `settings.json` |
| `protected-path-alert` | общий список: `.env*`, `CLAUDE.md`, `AGENTS.md`, `.claude`, `.agents`, `.mcp.json`, `.husky`, `.github/workflows`, `docker-compose.yml`, каталоги `migrations` |
| `injection-alert` | остаётся только поиск подозрительных фраз: протокол маркера живёт в `CLAUDE.md` проекта, плагин его не поставляет |
| `post-tool-use` | Prettier, только если установлен в проекте |
| `notification` | без изменений по логике |

## Проверка

- `claude plugin validate` для маркетплейса и плагина.
- Каждый хук запускается с тестовым JSON на входе: срабатывание и пропуск.
- Загрузка через `claude --plugin-dir ./plugins/base`.

## На усмотрение исполнителя

Тексты README и формулировки скилов.

## Замечание по использованию

В `family-budget` при включённом плагине хуки сработают дважды, пока там остаются свои копии.
