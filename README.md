# MVVM Tasks

Flutter-приложение для задания "Приложение на MVVM".

## Что реализовано

- чистая архитектура: `domain`, `data`, `presentation`;
- MVVM через пакет `elementary`;
- экран списка задач без `setState` в UI;
- доменные сущности, репозиторий и use cases;
- widget-тест загрузки и переключения задачи.

## Структура

```text
lib/
  main.dart
  src/
    app/
    features/tasks/
      data/
      domain/
      presentation/
```

## Запуск

```bash
flutter pub get
flutter run
```

## Проверка

```bash
flutter analyze
flutter test
```
