# Photo Paint

## Описание
Photo Paint — это Flutter-приложение для рисования, работы с изображениями и управления галереей, с поддержкой аутентификации пользователей через Firebase.

## Архитектура
Проект построен по принципам Clean Architecture и разделён на три основных слоя для каждой фичи:

- **Data** — работа с удалёнными и локальными источниками данных, реализация репозиториев.
- **Domain** — бизнес-логика, use case'ы, абстракции репозиториев и сущности.
- **Presentation** — UI, BLoC-слой, страницы и виджеты.

Каждая фича (auth, gallery, paint) инкапсулирует свою логику и структуру, что облегчает масштабирование и поддержку кода.

## Использованные технологии и пакеты
- **Flutter** — основной фреймворк для кроссплатформенной разработки.
- **BLoC (flutter_bloc)** — управление состоянием приложения.
- **Firebase (firebase_core, firebase_auth, firebase_ui_auth)** — аутентификация и интеграция с облаком.
- **Dio** — HTTP-клиент для работы с REST API.
- **GetIt** — сервис-локатор для внедрения зависимостей.
- **Dartz** — функциональные типы (Either, Option) для обработки ошибок.
- **Equatable** — сравнение объектов по значению.
- **screenshot, image_picker, cached_network_image, share_plus** — работа с изображениями, кеширование, обмен.
- **flutter_painter_v2, ios_color_picker** — инструменты для рисования.
- **flutter_local_notifications** — локальные уведомления.
- **google_fonts** — кастомные шрифты.

## Структура проекта
- `lib/core` — общие утилиты, константы, темы, базовые классы.
- `lib/features/auth` — аутентификация пользователей.
- `lib/features/gallery` — галерея изображений.
- `lib/features/paint` — функционал рисования и работы с изображениями.

## Запуск проекта
1. Установите зависимости:
	```sh
	flutter pub get
	```
2. Запустите приложение:
	```sh
	flutter run
	```

---
Автор: [Ваше имя]
# photo_paint

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
