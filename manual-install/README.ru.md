# Count Badges для Oracle APEX

[English](README.md)

Числовые бейджи рядом с пунктами **Navigation Menu** и вкладками **Region Display Selector** загружаются через AJAX.

![Демонстрация Count Badges](../docs/images/OracleApex-Label-Count-AJAX.gif)

## Ручная установка

Также доступны [инструкция в Word](instruction.docx) и [SQL-файл для импорта плагина Count Badges](../dynamic_action_plugin_count_badges.sql).

1. Добавь в приложение [JavaScript](apex-plugin-count-badges.js) и [CSS](apex-plugin-count-badges.css).
2. Создай процесс приложения **COUNT_TEST** с точкой выполнения **Ajax Callback**. Возьми код из [COUNT_TEST.sql](example/COUNT_TEST.sql). Тестовый запрос возвращает число `1`. Замени его своим запросом для подсчёта записей.
3. Создай процесс приложения **SET_AJAX** с точкой выполнения **On Load: After Footer (page template footer)**. Возьми код из [SET_AJAX.sql](example/SET_AJAX.sql). Он запускает индикатор загрузки и вызывает **COUNT_TEST**.

![Создание процесса SET_AJAX](../docs/images/1.%20Count-Label-Oracle-APEX-AJAX.png)

![Создание процесса COUNT_TEST](../docs/images/3.%20Count-Label-Oracle-APEX-AJAX.png)

![Вызов COUNT_TEST в SET_AJAX](../docs/images/5.%20Count-Label-Oracle-APEX-AJAX.png)

## Бейдж в Navigation Menu

В поле **Image/Class** нужного пункта меню добавь классы `COUNT_TEST js-three-quarters-loader`. Класс `COUNT_TEST` должен совпадать с ключом в ответе AJAX.

![Настройки пункта меню](../docs/images/6.%20Count-Label-Oracle-APEX-AJAX.png)

![Бейдж в боковом меню](../docs/images/Example-Navigation_Menu.gif)

## Бейдж в Region Display Selector

В заголовке региона, связанного с нужной вкладкой, используй такую разметку:

```html
<div class="COUNT_TEST js-three-quarters-loader">Заявки</div>
```

Для одновременного использования в меню и на вкладке задай разные классы и верни отдельный счётчик для каждого класса.

![Настройки заголовка региона](../docs/images/7.%20Count-Label-Oracle-APEX-AJAX.png)

![Бейдж на вкладке](../docs/images/Example-Region_Display_Selector.gif)

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>
