# Count Badges для Oracle APEX

[Read in English](README.md)

Count Badges — плагин Dynamic Action, который загружает числовые бейджи через AJAX. Счётчики можно показывать рядом с пунктами бокового меню, вкладками Region Display Selector и элементами страницы с HTML ID.

<p align="center">
  <img src="manual-install/docs/images/OracleApex-Label-Count-AJAX.gif" width="350" alt="Демонстрация Count Badges">
</p>

## Установка

1. Открой нужное приложение в Oracle APEX.
2. Перейди в **Shared Components → Plug-ins → Import**.
3. Загрузи [dynamic_action_plugin_count_badges.sql](dynamic_action_plugin_count_badges.sql), выбери своё приложение и заверши импорт.

Файл плагина выгружен из Oracle APEX **26.2.2**.

## Как пользоваться

1. В **Page Designer** создай Dynamic Action с событием **Page Load**.
2. Добавь **True Action** и выбери **Count Badges**.
3. Вставь SQL-запрос в поле **Badge Query**. Первая колонка должна возвращать ключ элемента типа `VARCHAR2`, вторая — счётчик типа `NUMBER`. Для каждого элемента верни одну строку. Отображаются только положительные значения.
4. Сохрани и запусти страницу.

### Добавить бейдж к пункту бокового меню

1. Открой **Shared Components → Navigation Menu** и выбери нужный пункт.
2. В **User Defined Attributes** выбери **Side Navigation Menu**, чтобы увидеть подписи полей этого шаблона. В **ID Attribute (A01)** укажи `orders-menu` и сохрани пункт. Используй это значение как ключ в запросе.

Чтобы бейджи меню отображались на нескольких страницах, создай Dynamic Action на **Global Page (Page 0)**.

### Добавить бейдж к вкладке Region Display Selector

1. В **Page Designer** выбери регион, который открывается по вкладке.
2. В разделе **Advanced** включи **Region Display Selector** и задай **HTML DOM ID** `orders-region`. Используй этот ID как ключ в запросе.

### Добавить бейдж к другому элементу страницы

Задай HTML ID контейнеру, например `<span id="orders-label">Заявки</span>`. В запросе укажи `orders-label` без `#`.

## Пример

Этот запрос покажет **7** рядом с пунктом меню и **3** на вкладке региона.

```sql
select cast('orders-menu' as varchar2(30)) as badge_key,
       7 as badge_count
from dual
union all
select cast('orders-region' as varchar2(30)),
       3
from dual
```

После проверки замени тестовые числа счётчиками из своего приложения.

## Ручная установка

В папке [manual-install](manual-install/) находятся JavaScript, CSS и SQL-примеры для настройки бейджей через процессы приложения. См. [инструкцию по ручной установке](manual-install/README.ru.md).

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>
