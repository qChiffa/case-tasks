# Кейс-задача № 4 — WEB-приложение «Каталог туров»

## Развёртывание

1. Выполнить `database.sql` в MS SQL Server Management Studio.
2. Открыть `TourCatalog.dpr` в Delphi 10.2.
3. В `WebModuleUnit.pas` → функция `GetConnection` указать логин и пароль SQL Server.
4. **Project → Build** — собрать проект.
5. Опубликовать в IIS (ISAPI DLL) или запустить Standalone `.exe`.

## Структура проекта

| Файл | Назначение |
|------|------------|
| `TourCatalog.dpr` | Точка входа приложения |
| `WebModuleUnit.pas` | Серверная логика, HTML-страницы |
| `WebModuleUnit.dfm` | Настройка WebBroker (обработчик запросов) |
| `database.sql` | Схема БД MS SQL Server |

## Маршруты

| URL | Действие |
|-----|----------|
| `/` | Список туров |
| `/?id=1` | Карточка тура |
| `/?action=request&id=1` | Форма заявки |
| `/?action=submit&id=1` (POST) | Отправка заявки |

## Требования

- Delphi 10.2+
- MS SQL Server
- IIS (для публикации ISAPI)
- Драйвер DBX MSSQL
