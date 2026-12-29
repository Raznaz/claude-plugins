# План: плагин `base`

Spec: `docs/superpowers/specs/2026-12-29-base-plugin-design.md`. Коммиты делает пользователь.

## Задачи

- [x] 1. Манифесты: `.claude-plugin/marketplace.json` (`raznaz`), `plugins/base/.claude-plugin/plugin.json` (без `version`); удалить черновики.
- [x] 2. Тесты хуков `tests/hooks.test.sh` (сначала падают).
- [x] 3. Хуки: `plugins/base/scripts/`, `plugins/base/hooks/hooks.json`.
- [x] 4. Скилы: `git-commit`, `pr-create`, `write-tests`, `feature`.
- [x] 5. README, `.gitignore`.
- [x] 6. Проверка: тесты, `claude plugin validate`, загрузка через `--plugin-dir`, поиск личных данных.

## Что проверить особо

- Проект не в git: хуки молча выходят.
- Путь проекта с пробелом: хуки работают.
- Повторный Stop: то же предупреждение не повторяется.
