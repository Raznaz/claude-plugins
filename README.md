# claude-plugins

Маркетплейс `raznaz` с плагином [`raznaz-base`](plugins/base/README.md) для Claude Code.

## Установка

```bash
claude plugin marketplace add Raznaz/claude-plugins
claude plugin install raznaz-base@raznaz
```

## Обновление

```bash
claude plugin marketplace update raznaz
claude plugin update raznaz-base@raznaz
```

## Разработка

```bash
tests/hooks.test.sh
claude plugin validate .
claude plugin validate plugins/base
claude --plugin-dir plugins/base
```
