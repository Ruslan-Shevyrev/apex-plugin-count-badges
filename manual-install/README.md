<p align="center">
	<img src="../docs/images/OracleApex-Label-Count-AJAX.gif" width="350" alt="Count Badges demo">
</p>

# Count Badges for Oracle APEX

[Русский](README.ru.md)

Adds a label with a number next to a ***Navigation Menu*** item or ***Region Display Selector*** using **AJAX**.

***1. Navigation Menu:***
<p align="left">
	<img src="../docs/images/1.%20Examle%20Count-Label-Oracle-APEX-AJAX.png" width="150" title="Example Navigation Menu">
</p>

***2. Region Display Selector:***
<p align="left">
	<img src="../docs/images/2.%20Examle%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Example Region Display Selector">
</p>

## Manual installation

See also the [Word guide](instruction.docx) and the [Count Badges plug-in import file](../dynamic_action_plugin_count_badges.sql).

1. Add [apex-plugin-count-badges.js](apex-plugin-count-badges.js) and [apex-plugin-count-badges.css](apex-plugin-count-badges.css) to your application.

2. Create Application Process

See [SET_AJAX.sql](example/SET_AJAX.sql).

<p align="center">
	<img src="../docs/images/1.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application process">
</p>

:exclamation: **Point:** ***"On Load: After Footer (page template footer)"***

**Code:**

```
BEGIN
	HTP.p ('<script type="text/javascript">');
	HTP.p ('addNavigationBadgeLoader();');
	--register your AJAX Process here
	HTP.p ('</script>');
END;
```

<p align="center">
	<img src="../docs/images/2.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application code">
</p>


## How to use
1. Create Application Process (AJAX)

See [COUNT_TEST.sql](example/COUNT_TEST.sql).

<p align="center">
	<img src="../docs/images/3.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application process">
</p>

:exclamation: **Point:** ***"Ajax Callback: Run this application process when requested by a page process"***

Code

```
DECLARE
	COUNT_TEST  NUMBER;
BEGIN

SELECT 1
	INTO COUNT_TEST
	FROM DUAL;

/*Write your query here*/
--DBMS_LOCK.SLEEP(5); --for Test only

	htp.p('[{'||
		'"COUNT_TEST": '||COUNT_TEST||
		'}]');
END;
```

<p align="center">
	<img src="../docs/images/4.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application code">
</p>

2. Register the Ajax callback in **SET_AJAX**.

```
BEGIN
	HTP.p ('<script type="text/javascript">');
	HTP.p (   'addNavigationBadgeLoader();');
	HTP.p (   'addNavigationBadge(''COUNT_TEST'');');
	--register your AJAX Process here
	HTP.p ('</script>');
END;
```

<p align="center">
	<img src="../docs/images/5.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application code">
</p>

3. Add to **Navigation Menu**

Add your class from step 1 and js-three-quarters-loader to ***Image/Class***

```
COUNT_TEST js-three-quarters-loader
```

<p align="center">
	<img src="../docs/images/6.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application code">
</p>

4. Add to **Region Display Selector**

Title of your Region must look like:

```
<div class="COUNT_TEST js-three-quarters-loader">Test Label</div>
```

<p align="center">
	<img src="../docs/images/7.%20Count-Label-Oracle-APEX-AJAX.png" width="350" title="Application code">
</p>

## WARNING

Do not add the same class to Navigation Menu and Region Display Selector at the same time.

## Example

<table>
	<tr>
		<td valign="center" width="49%"><img src="../docs/images/Example-Navigation_Menu.gif" title="Navigation Menu Example"></td>
		<td valign="center" width="49%"><img src="../docs/images/Example-Region_Display_Selector.gif" title="Region Display Selector Example"></td>
	</tr>
</table>

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>
