# Script to create final 4 IDP tables (Secret, Dashboard, Security Scan, Compliance)

$timestamp = "2026-05-14 16:02:00"
$package = "926613e4c37c0390f6ebf8ddd401313e"
$scope = "x_146833_idpkiroq"

# Helper functions
function Create-TableDefinition {
    param($tableName, $label, $sysId)
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_db_object">
    <sys_db_object action="INSERT_OR_UPDATE">
        <access/>
        <actions_access>true</actions_access>
        <alter_access>true</alter_access>
        <caller_access/>
        <client_script_access>true</client_script_access>
        <configuration_access>false</configuration_access>
        <create_access>true</create_access>
        <create_access_controls>false</create_access_controls>
        <delete_access>false</delete_access>
        <extension_model/>
        <is_extendable>false</is_extendable>
        <label>$label</label>
        <live_feed_enabled>false</live_feed_enabled>
        <name>$tableName</name>
        <number_ref/>
        <provider_class/>
        <read_access>true</read_access>
        <scriptable_table>false</scriptable_table>
        <super_class/>
        <sys_class_code/>
        <sys_class_name>sys_db_object</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>$timestamp</sys_created_on>
        <sys_id>$sysId</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$label</sys_name>
        <sys_package display_value="IDP Kiroq" source="$scope">$package</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">$package</sys_scope>
        <sys_update_name>sys_db_object_$tableName</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>$timestamp</sys_updated_on>
        <update_access>true</update_access>
        <user_role/>
        <ws_access>true</ws_access>
    </sys_db_object>
</record_update>
"@
    $filename = "926613e4c37c0390f6ebf8ddd401313e/update/sys_db_object/sys_db_object_$tableName.xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created table: $filename"
}

function Create-Field {
    param($tableName, $field)
    $isReference = $field.type -eq "reference"
    $isChoice = $field.type -eq "choice"
    $isUrl = $field.type -eq "url"
    $isInteger = $field.type -eq "integer"
    $isDecimal = $field.type -eq "decimal"
    $isDateTime = $field.type -eq "glide_date_time"
    $isJSON = $field.type -eq "json"
    $isScript = $field.type -eq "script"
    
    $internalType = $field.type
    $typeDisplay = switch ($field.type) {
        "reference" { "Reference" }
        "url" { "URL" }
        "choice" { "Choice" }
        "integer" { "Integer" }
        "decimal" { "Decimal" }
        "glide_date_time" { "Date/Time" }
        "json" { "JSON" }
        "script" { "Script (Plain)" }
        default { "String" }
    }
    
    if ($isChoice -or $isJSON) { $internalType = "string" }
    
    $choice = if ($isChoice) { "3" } else { "0" }
    $elementRef = if ($isReference) { "true" } else { "false" }
    $attributes = if ($isUrl) { "encode_utf8=false" } else { "" }
    $displayValue = if ($field.display) { "true" } else { "false" }
    $mandatoryValue = if ($field.mandatory) { "true" } else { "false" }
    $uniqueValue = if ($field.unique) { "true" } else { "false" }
    
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_dictionary">
    <sys_dictionary action="INSERT_OR_UPDATE">
        <active>true</active>
        <array>false</array>
        <attributes>$attributes</attributes>
        <audit>false</audit>
        <calculation/>
        <choice>$choice</choice>
        <choice_field/>
        <choice_table/>
        <column_label>$($field.label)</column_label>
        <comments/>
        <create_roles/>
        <default_value/>
        <defaultsort/>
        <delete_roles/>
        <dependent/>
        <dependent_on_field/>
        <display>$displayValue</display>
        <dynamic_creation>false</dynamic_creation>
        <dynamic_creation_script/>
        <dynamic_default_value/>
        <dynamic_ref_qual/>
        <element>$($field.element)</element>
        <element_reference>$elementRef</element_reference>
        <foreign_database/>
        <formula/>
        <function_definition/>
        <function_field>false</function_field>
        <internal_type display_value="$typeDisplay">$internalType</internal_type>
        <mandatory>$mandatoryValue</mandatory>
        <max_length>$($field.max_length)</max_length>
        <name>$tableName</name>
        <next_element/>
        <primary>false</primary>
        <read_only>false</read_only>
        <read_roles/>
        <reference>$($field.reference)</reference>
        <reference_cascade_rule/>
        <reference_floats>false</reference_floats>
        <reference_key/>
        <reference_qual/>
        <reference_qual_condition/>
        <reference_type/>
        <spell_check>false</spell_check>
        <staged>false</staged>
        <sys_class_name>sys_dictionary</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>$timestamp</sys_created_on>
        <sys_id>$($field.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$($field.label)</sys_name>
        <sys_package display_value="IDP Kiroq" source="$scope">$package</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">$package</sys_scope>
        <sys_update_name>sys_dictionary_${tableName}_$($field.element)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>$timestamp</sys_updated_on>
        <table_reference>false</table_reference>
        <text_index>false</text_index>
        <unique>$uniqueValue</unique>
        <use_dependent_field>false</use_dependent_field>
        <use_dynamic_default>false</use_dynamic_default>
        <use_reference_qualifier>simple</use_reference_qualifier>
        <virtual>false</virtual>
        <virtual_type>script</virtual_type>
        <widget/>
        <write_roles/>
        <xml_view>false</xml_view>
    </sys_dictionary>
</record_update>
"@
    $filename = "926613e4c37c0390f6ebf8ddd401313e/update/sys_dictionary/sys_dictionary_${tableName}_$($field.element).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
}

function Create-Choice {
    param($tableName, $element, $choice)
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_choice">
    <sys_choice action="INSERT_OR_UPDATE">
        <dependent_value/>
        <element>$element</element>
        <hint/>
        <inactive>false</inactive>
        <label>$($choice.label)</label>
        <language>en</language>
        <name>$tableName</name>
        <sequence>$($choice.sequence)</sequence>
        <sys_class_name>sys_choice</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>$timestamp</sys_created_on>
        <sys_id>$($choice.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$tableName.$element</sys_name>
        <sys_package display_value="IDP Kiroq" source="$scope">$package</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">$package</sys_scope>
        <sys_update_name>sys_choice_${tableName}_${element}_$($choice.value)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>$timestamp</sys_updated_on>
        <value>$($choice.value)</value>
    </sys_choice>
</record_update>
"@
    $filename = "926613e4c37c0390f6ebf8ddd401313e/update/sys_choice/sys_choice_${tableName}_${element}_$($choice.value).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Creating Final 4 IDP Tables" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$totalFiles = 0

# TABLE 7: Secrets Management (u_idp_secret)
Write-Host "`n[7/10] Creating Secrets Management Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_secret" "IDP Secret" "0a6613e4c37c0390f6ebf8ddd4013700"
$totalFiles++

$secretFields = @(
    @{element="secret_name"; label="Secret Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013701"; display=$true; unique=$false},
    @{element="secret_type"; label="Secret Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013702"; display=$false; unique=$false},
    @{element="project"; label="Project"; type="reference"; reference="u_idp_project"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013703"; display=$false; unique=$false},
    @{element="vault_path"; label="Vault Path"; type="string"; reference=""; mandatory=$false; max_length="500"; sys_id="0a6613e4c37c0390f6ebf8ddd4013704"; display=$false; unique=$false},
    @{element="rotation_policy"; label="Rotation Policy"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013705"; display=$false; unique=$false},
    @{element="last_rotated"; label="Last Rotated"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013706"; display=$false; unique=$false},
    @{element="expires"; label="Expires"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013707"; display=$false; unique=$false},
    @{element="owner"; label="Owner"; type="reference"; reference="sys_user"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013708"; display=$false; unique=$false}
)

foreach ($field in $secretFields) {
    Create-Field "u_idp_secret" $field
    $totalFiles++
}

$secretTypeChoices = @(
    @{value="api_key"; label="API Key"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013720"},
    @{value="password"; label="Password"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013721"},
    @{value="certificate"; label="Certificate"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013722"},
    @{value="token"; label="Token"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013723"}
)
foreach ($choice in $secretTypeChoices) {
    Create-Choice "u_idp_secret" "secret_type" $choice
    $totalFiles++
}

$rotationChoices = @(
    @{value="manual"; label="Manual"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013730"},
    @{value="30days"; label="30 Days"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013731"},
    @{value="60days"; label="60 Days"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013732"},
    @{value="90days"; label="90 Days"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013733"}
)
foreach ($choice in $rotationChoices) {
    Create-Choice "u_idp_secret" "rotation_policy" $choice
    $totalFiles++
}

Write-Host "Secret table complete: $($secretFields.Count) fields + $($secretTypeChoices.Count + $rotationChoices.Count) choices" -ForegroundColor Green

# TABLE 8: Observability Dashboards (u_idp_dashboard)
Write-Host "`n[8/10] Creating Observability Dashboards Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_dashboard" "IDP Dashboard" "0a6613e4c37c0390f6ebf8ddd4013800"
$totalFiles++

$dashboardFields = @(
    @{element="dashboard_name"; label="Dashboard Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013801"; display=$true; unique=$false},
    @{element="dashboard_type"; label="Dashboard Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013802"; display=$false; unique=$false},
    @{element="project"; label="Project"; type="reference"; reference="u_idp_project"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013803"; display=$false; unique=$false},
    @{element="environment"; label="Environment"; type="reference"; reference="u_idp_environment_request"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013804"; display=$false; unique=$false},
    @{element="dashboard_url"; label="Dashboard URL"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013805"; display=$false; unique=$false},
    @{element="tool"; label="Tool"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013806"; display=$false; unique=$false},
    @{element="refresh_interval"; label="Refresh Interval (seconds)"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013807"; display=$false; unique=$false}
)

foreach ($field in $dashboardFields) {
    Create-Field "u_idp_dashboard" $field
    $totalFiles++
}

$dashboardTypeChoices = @(
    @{value="metrics"; label="Metrics"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013820"},
    @{value="logs"; label="Logs"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013821"},
    @{value="traces"; label="Traces"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013822"},
    @{value="alerts"; label="Alerts"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013823"}
)
foreach ($choice in $dashboardTypeChoices) {
    Create-Choice "u_idp_dashboard" "dashboard_type" $choice
    $totalFiles++
}

$toolChoices = @(
    @{value="cloudwatch"; label="CloudWatch"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013830"},
    @{value="grafana"; label="Grafana"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013831"},
    @{value="prometheus"; label="Prometheus"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013832"},
    @{value="datadog"; label="Datadog"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013833"},
    @{value="newrelic"; label="New Relic"; sequence=500; sys_id="0a6613e4c37c0390f6ebf8ddd4013834"}
)
foreach ($choice in $toolChoices) {
    Create-Choice "u_idp_dashboard" "tool" $choice
    $totalFiles++
}

Write-Host "Dashboard table complete: $($dashboardFields.Count) fields + $($dashboardTypeChoices.Count + $toolChoices.Count) choices" -ForegroundColor Green

# TABLE 9: Security Scans (u_idp_security_scan)
Write-Host "`n[9/10] Creating Security Scans Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_security_scan" "IDP Security Scan" "0a6613e4c37c0390f6ebf8ddd4013900"
$totalFiles++

$scanFields = @(
    @{element="scan_id"; label="Scan ID"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013901"; display=$true; unique=$false},
    @{element="scan_type"; label="Scan Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013902"; display=$false; unique=$false},
    @{element="project"; label="Project"; type="reference"; reference="u_idp_project"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013903"; display=$false; unique=$false},
    @{element="pipeline"; label="Pipeline"; type="reference"; reference="u_idp_pipeline"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013904"; display=$false; unique=$false},
    @{element="scan_date"; label="Scan Date"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013905"; display=$false; unique=$false},
    @{element="status"; label="Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013906"; display=$false; unique=$false},
    @{element="critical_issues"; label="Critical Issues"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013907"; display=$false; unique=$false},
    @{element="high_issues"; label="High Issues"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013908"; display=$false; unique=$false},
    @{element="medium_issues"; label="Medium Issues"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013909"; display=$false; unique=$false},
    @{element="low_issues"; label="Low Issues"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013910"; display=$false; unique=$false},
    @{element="report_url"; label="Report URL"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013911"; display=$false; unique=$false}
)

foreach ($field in $scanFields) {
    Create-Field "u_idp_security_scan" $field
    $totalFiles++
}

$scanTypeChoices = @(
    @{value="sast"; label="SAST"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013920"},
    @{value="dast"; label="DAST"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013921"},
    @{value="dependency"; label="Dependency"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013922"},
    @{value="container"; label="Container"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013923"},
    @{value="iac"; label="IaC"; sequence=500; sys_id="0a6613e4c37c0390f6ebf8ddd4013924"}
)
foreach ($choice in $scanTypeChoices) {
    Create-Choice "u_idp_security_scan" "scan_type" $choice
    $totalFiles++
}

$scanStatusChoices = @(
    @{value="passed"; label="Passed"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013930"},
    @{value="failed"; label="Failed"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013931"},
    @{value="warning"; label="Warning"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013932"}
)
foreach ($choice in $scanStatusChoices) {
    Create-Choice "u_idp_security_scan" "status" $choice
    $totalFiles++
}

Write-Host "Security Scan table complete: $($scanFields.Count) fields + $($scanTypeChoices.Count + $scanStatusChoices.Count) choices" -ForegroundColor Green

# TABLE 10: Compliance Policies (u_idp_compliance)
Write-Host "`n[10/10] Creating Compliance Policies Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_compliance" "IDP Compliance" "0a6613e4c37c0390f6ebf8ddd4014000"
$totalFiles++

$complianceFields = @(
    @{element="policy_name"; label="Policy Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4014001"; display=$true; unique=$false},
    @{element="policy_type"; label="Policy Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4014002"; display=$false; unique=$false},
    @{element="description"; label="Description"; type="string"; reference=""; mandatory=$false; max_length="1000"; sys_id="0a6613e4c37c0390f6ebf8ddd4014003"; display=$false; unique=$false},
    @{element="requirements"; label="Requirements"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4014004"; display=$false; unique=$false},
    @{element="enforcement_level"; label="Enforcement Level"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4014005"; display=$false; unique=$false},
    @{element="applicable_resources"; label="Applicable Resources"; type="string"; reference=""; mandatory=$false; max_length="500"; sys_id="0a6613e4c37c0390f6ebf8ddd4014006"; display=$false; unique=$false},
    @{element="validation_script"; label="Validation Script"; type="script"; reference=""; mandatory=$false; max_length="8000"; sys_id="0a6613e4c37c0390f6ebf8ddd4014007"; display=$false; unique=$false}
)

foreach ($field in $complianceFields) {
    Create-Field "u_idp_compliance" $field
    $totalFiles++
}

$policyTypeChoices = @(
    @{value="security"; label="Security"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4014020"},
    @{value="data_privacy"; label="Data Privacy"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4014021"},
    @{value="regulatory"; label="Regulatory"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4014022"}
)
foreach ($choice in $policyTypeChoices) {
    Create-Choice "u_idp_compliance" "policy_type" $choice
    $totalFiles++
}

$enforcementChoices = @(
    @{value="advisory"; label="Advisory"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4014030"},
    @{value="warning"; label="Warning"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4014031"},
    @{value="blocking"; label="Blocking"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4014032"}
)
foreach ($choice in $enforcementChoices) {
    Create-Choice "u_idp_compliance" "enforcement_level" $choice
    $totalFiles++
}

Write-Host "Compliance table complete: $($complianceFields.Count) fields + $($policyTypeChoices.Count + $enforcementChoices.Count) choices" -ForegroundColor Green

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "ALL TABLES COMPLETE!" -ForegroundColor Green
Write-Host "Total files created: $totalFiles" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Made with Bob
