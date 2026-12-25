# Count Badges for Oracle APEX

[Читать на русском](README.ru.md)

Count Badges is a Dynamic Action plug-in that loads numeric badges via AJAX. Use it to show counts next to side navigation menu entries, Region Display Selector tabs, or page elements with an HTML ID.

<p align="center">
  <img src="manual-install/docs/images/OracleApex-Label-Count-AJAX.gif" width="350" alt="Count Badges demo">
</p>

## Install

1. Open the target application in Oracle APEX.
2. Go to **Shared Components → Plug-ins → Import**.
3. Upload [dynamic_action_plugin_count_badges.sql](dynamic_action_plugin_count_badges.sql), select your application, and complete the import.

The import file was exported from Oracle APEX **26.2.2**.

## How to use

1. In **Page Designer**, create a Dynamic Action with the **Page Load** event.
2. Add a **True Action** and select **Count Badges**.
3. Enter a SQL query in **Badge Query**. Return the target key as a `VARCHAR2` in the first column and the count as a `NUMBER` in the second. Return one row per target. Only positive counts are displayed.
4. Save and run the page.

### Add a badge to a side navigation menu entry

1. Open **Shared Components → Navigation Menu** and edit the entry.
2. Under **User Defined Attributes**, select **Side Navigation Menu** to show the template's field labels. Set **ID Attribute (A01)** to `orders-menu` and save. Use this value as the target key in your query.

For menu badges on multiple pages, create the Dynamic Action on **Global Page (Page 0)**.

### Add a badge to a Region Display Selector tab

1. In **Page Designer**, select the region that the tab displays.
2. Under **Advanced**, enable **Region Display Selector** and set **HTML DOM ID** to `orders-region`. Use that ID as the target key in your query.

### Add a badge to another page element

Give a container element an HTML ID, for example `<span id="orders-label">Orders</span>`. Use `orders-label` as the target key without a leading `#`.

## Example

This query shows **7** next to the menu entry and **3** on the region tab.

```sql
select cast('orders-menu' as varchar2(30)) as badge_key,
       7 as badge_count
from dual
union all
select cast('orders-region' as varchar2(30)),
       3
from dual
```

Once the badges appear, replace the test values with counts from your application.

## Manual installation

The [manual-install](manual-install/) folder contains the JavaScript, CSS, and SQL examples for setting up badges with application processes. See the [manual installation guide](manual-install/README.md).

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>
