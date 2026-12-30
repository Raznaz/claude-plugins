# raznaz-base

Нужны `jq` и `git`; `gh` — для `/raznaz-base:pr-create`. Уведомления работают только на macOS.

## Скилы

| Скил | Что делает |
|---|---|
| `/raznaz-base:git-commit` | коммит по Conventional Commits, без push |
| `/raznaz-base:pr-create` | push ветки и pull request |
| `/raznaz-base:write-tests <файл>` | тесты для указанного файла |
| `/raznaz-base:feature <название>` | описание задачи по шаблону |

## Хуки

| Хук | Когда | Что делает |
|---|---|---|
| `prompt-guard` | отправка сообщения | не пропускает секреты |
| `webfetch-domain-guard` | WebFetch | домены из списка разрешает, остальные спрашивает |
| `post-tool-use` | Edit, Write | Prettier, если установлен в проекте |
| `protected-path-alert` | конец ответа | сообщает об изменении `.env*`, настроек агента, CI, миграций |
| `injection-alert` | конец ответа | сообщает о фразах prompt injection в результатах инструментов |
| `notification` | ожидание ввода | уведомление |

Список доменов — в [scripts/webfetch-domain-guard.sh](scripts/webfetch-domain-guard.sh). Служебные файлы хуки пишут в `.git/claude-hooks/`; вне git-репозитория оповещения о файлах и injection не работают.
