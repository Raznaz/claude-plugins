---
name: feature
description: Use when the user types /feature or asks to describe or draft a task for a new feature before implementing it.
argument-hint: <feature name or short description>
---

# Describe a new feature

Feature: `$ARGUMENTS`

Fill the template below from the user's words and the code, and show it to the user. Do not implement anything. Mark what neither the user nor the code answers as an open question instead of inventing it. Drop sections that do not apply. Write in the user's language.

```markdown
# Новая функциональность: <название>

## Цель

<!-- Что должно получиться, с точки зрения пользователя. -->

## Зачем

<!-- Какую проблему решает: это помогает выбирать там, где задача не всё оговаривает. -->

## Критерии готовности

<!-- Проверяемые утверждения: что работает, какие ответы и ошибки ожидаются. -->

## Модель данных

## Интерфейс (API, UI или CLI)

## Паттерн

<!-- На какой существующий код ориентироваться. -->

## Ограничения

<!-- Только то, что не видно из кода и CLAUDE.md, с причиной. Шаги не расписывать, если порядок не важен. -->

- Зависимости добавлять, только если они названы в задаче: каждую потом придётся поддерживать.
```
