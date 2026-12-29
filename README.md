# claude-plugins

Маркетплейс `raznaz` с плагином [`base`](plugins/base/README.md) для Claude Code.

## Установка

```bash
claude plugin marketplace add Raznaz/claude-plugins
claude plugin install base@raznaz
```

## Обновление

```bash
claude plugin marketplace update raznaz
claude plugin update base@raznaz
```

## Разработка

```bash
tests/hooks.test.sh
claude plugin validate .
claude plugin validate plugins/base
claude --plugin-dir plugins/base
```
