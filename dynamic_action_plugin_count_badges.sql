prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>44407935964197361606
,p_default_application_id=>40215
,p_default_id_offset=>0
,p_default_owner=>'WKSP_APEXRUSLAN'
);
end;
/
 
prompt APPLICATION 40215 - Plugins Demo
--
-- Application Export:
--   Application:     40215
--   Name:            Plugins Demo
--   Date and Time:   11:12 Friday December 25, 2026
--   Exported By:     RUSLAN-SHEVYREV@MAIL.RU
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 27054815390462680475
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/dynamic_action/com_ruslanshevyrev_navigation_badges
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(27054815390462680475)
,p_plugin_type=>'DYNAMIC ACTION'
,p_name=>'COM.RUSLANSHEVYREV.NAVIGATION_BADGES'
,p_display_name=>'Count Badges'
,p_apexlang_name=>'countBadges'
,p_category=>'EXECUTE'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'function render_badges(',
'    p_dynamic_action in apex_plugin.t_dynamic_action,',
'    p_plugin         in apex_plugin.t_plugin',
') return apex_plugin.t_dynamic_action_render_result is',
'    l_result apex_plugin.t_dynamic_action_render_result;',
'begin',
'    apex_css.add(',
'        p_key => ''com.ruslanshevyrev.navigation-badges'',',
'        p_css => q''[',
'.apex-nav-count-badge {',
'    display: inline-block;',
'    position: static;',
'    min-width: 1.5em;',
'    margin-inline-start: 0.5em;',
'    padding: 0.1em 0.45em;',
'    border-radius: 1em;',
'    background: var(--ut-palette-primary, #0066b8);',
'    color: var(--ut-palette-primary-contrast, #fff);',
'    font-size: 0.85em;',
'    line-height: 1.4;',
'    text-align: center;',
'}',
']''',
'    );',
'    apex_javascript.add_inline_code(',
'        p_key  => ''com.ruslanshevyrev.navigation-badges'',',
'        p_code => q''!',
'apex.navigationCountBadges = (function () {',
'    const actionStates = new WeakMap();',
'    const keyPattern = /^[a-zA-Z0-9_-]+$/;',
'    return function () {',
'        const context = this;',
'        const action = context.action;',
'        let state = actionStates.get(action);',
'        if (!state) {',
'            state = { revision: 0, badges: [] };',
'            actionStates.set(action, state);',
'        }',
'        const revision = ++state.revision;',
'        apex.server.plugin(action.ajaxIdentifier, {}, { dataType: "json" })',
'            .done(function (rows) {',
'                if (revision === state.revision) {',
'                    state.badges.forEach(function (badge) { badge.remove(); });',
'                    state.badges = [];',
'                    const counts = new Map();',
'                    rows.forEach(function (row) {',
'                        if (keyPattern.test(row.key) && row.key !== null) {',
'                            counts.set(row.key, row.count);',
'                        }',
'                    });',
'                    counts.forEach(function (count, key) {',
'                        if (!(count > 0)) {',
'                            return;',
'                        }',
'                        const escapedKey = CSS.escape(key);',
'                        const findTabs = function (regionId) {',
'                            return document.querySelectorAll(',
'                                ''.apex-rds a[href="#'' + regionId + ''"], '' +',
'                                ''.apex-rds a[aria-controls="'' + regionId + ''"]''',
'                            );',
'                        };',
'                        let tabs = findTabs(escapedKey);',
'                        if (!tabs.length) {',
'                            tabs = findTabs(CSS.escape("SR_" + key));',
'                        }',
'                        const element = document.getElementById(key);',
'                        const menuLabels = [];',
'                        if (!tabs.length && !element) {',
'                            document.querySelectorAll(".t-TreeNav.a-TreeView").forEach(function (tree) {',
'                                const contents = apex.jQuery(tree).find(".a-TreeView-content");',
'                                const nodes = apex.jQuery(tree).treeView("getNodes", contents);',
'                                contents.each(function (index) {',
'                                    const node = nodes[index];',
'                                    const label = this.querySelector(".a-TreeView-label");',
'                                    if (node && String(node.id) === key && label) {',
'                                        menuLabels.push(label);',
'                                    }',
'                                });',
'                            });',
'                        }',
'                        const marker = "." + escapedKey +',
'                            ":is(.js-apex-nav-badge, .js-three-quarters-loader)";',
'                        const selector = ".t-TreeNav " + marker + " + a, " +',
'                            ".apex-rds-container " + marker;',
'                        const targets = tabs.length ? tabs :',
'                            element ? [element] :',
'                            menuLabels.length ? menuLabels : document.querySelectorAll(selector);',
'                        targets.forEach(function (target) {',
'                            const badge = document.createElement("span");',
'                            badge.className = "apex-nav-count-badge";',
'                            badge.textContent = String(count);',
'                            target.appendChild(badge);',
'                            state.badges.push(badge);',
'                        });',
'                    });',
'                }',
'                apex.da.resume(context.resumeCallback, false);',
'            })',
'            .fail(function () {',
'                apex.da.resume(context.resumeCallback, true);',
'            });',
'    };',
'}());',
'!''',
'    );',
'    l_result.javascript_function := ''function () { apex.navigationCountBadges.call(this); }'';',
'    l_result.ajax_identifier := apex_plugin.get_ajax_identifier;',
'    return l_result;',
'end render_badges;',
'function ajax_badges(',
'    p_dynamic_action in apex_plugin.t_dynamic_action,',
'    p_plugin         in apex_plugin.t_plugin',
') return apex_plugin.t_dynamic_action_ajax_result is',
'    l_result apex_plugin.t_dynamic_action_ajax_result;',
'    l_columns apex_plugin_util.t_column_value_list2;',
'    l_types apex_application_global.vc_arr2;',
'begin',
'    l_types(1) := apex_plugin_util.c_data_type_varchar2;',
'    l_types(2) := apex_plugin_util.c_data_type_number;',
'    l_columns := apex_plugin_util.get_data2(',
'        p_sql_statement   => p_dynamic_action.attribute_01,',
'        p_min_columns     => 2,',
'        p_max_columns     => 2,',
'        p_data_type_list  => l_types,',
'        p_component_name  => ''Navigation Badges - Badge Query''',
'    );',
'    apex_json.open_array;',
'    if l_columns.exists(1) then',
'        for i in 1 .. l_columns(1).value_list.count loop',
'            apex_json.open_object;',
'            apex_json.write(''key'', l_columns(1).value_list(i).varchar2_value, true);',
'            apex_json.write(''count'', l_columns(2).value_list(i).number_value, true);',
'            apex_json.close_object;',
'        end loop;',
'    end if;',
'    apex_json.close_array;',
'    return l_result;',
'end ajax_badges;',
''))
,p_api_version=>1
,p_render_function=>'render_badges'
,p_ajax_function=>'ajax_badges'
,p_standard_attributes=>'ONLOAD:WAIT_FOR_RESULT:STOP_EXECUTION_ON_ERROR'
,p_substitute_attributes=>true
,p_help_text=>'Displays numeric badges in the Navigation Menu and Region Display Selector.'
,p_version_identifier=>'1.1.2'
,p_about_url=>'https://github.com/Ruslan-Shevyrev/apex-plugin-count-badges'
,p_files_version=>2461400111211
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(27054815390462680476)
,p_plugin_id=>wwv_flow_imp.id(27054815390462680475)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'attribute_01'
,p_prompt=>'Badge Query'
,p_apexlang_name=>'badgeQuery'
,p_attribute_type=>'SQL'
,p_is_required=>true
,p_sql_min_column_count=>2
,p_sql_max_column_count=>2
,p_is_translatable=>false
,p_help_text=>'Return two columns: a region ID, HTML ID, Side Navigation Menu ID Attribute (A01), or marker CSS class (VARCHAR2), and the badge count (NUMBER). Return one row per key. Only positive counts are displayed.'
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
