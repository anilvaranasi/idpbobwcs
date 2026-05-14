# Master script to create all remaining IDP tables
# This script generates table definitions, fields, and choice lists for all remaining tables

$timestamp = "2026-05-14 16:00:00"
$package = "926613e4c37c0390f6ebf8ddd401313e"
$scope = "x_146833_idpkiroq"

# Helper function to create table definition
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

# Helper function to create field
function Create-Field {
    param($tableName, $field)
    
    $isReference = $field.type -eq "reference"
    $isChoice = $field.type -eq "choice"
    $isUrl = $field.type -eq "url"
    $isInteger = $field.type -eq "integer"
    $isDecimal = $field.type -eq "decimal"
    $isDateTime = $field.type -eq "glide_date_time"
    $isJSON = $field.type -eq "json"
    
    $internalType = $field.type
    $typeDisplay = switch ($field.type) {
        "reference" { "Reference" }
        "url" { "URL" }
        "choice" { "Choice" }
        "integer" { "Integer" }
        "decimal" { "Decimal" }
        "glide_date_time" { "Date/Time" }
        "json" { "JSON" }
        default { "String" }
    }
    
    if ($isChoice) { $internalType = "string" }
    if ($isJSON) { $internalType = "string" }
    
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

# Helper function to create choice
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
Write-Host "Creating All Remaining IDP Tables" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$totalFiles = 0

# TABLE 3: Environment Requests (u_idp_environment_request)
Write-Host "`n[3/10] Creating Environment Requests Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_environment_request" "IDP Environment Request" "0a6613e4c37c0390f6ebf8ddd4013300"
$totalFiles++

$envFields = @(
    @{element="request_number"; label="Request Number"; type="string"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013301"; display=$true; unique=$false},
    @{element="requested_by"; label="Requested By"; type="reference"; reference="sys_user"; mandatory=$true; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013302"; display=$false; unique=$false},
    @{element="project_name"; label="Project Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013303"; display=$false; unique=$false},
    @{element="environment_type"; label="Environment Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013304"; display=$false; unique=$false},
    @{element="catalog_item"; label="Catalog Item"; type="reference"; reference="u_idp_platform_catalog"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013305"; display=$false; unique=$false},
    @{element="configuration"; label="Configuration"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013306"; display=$false; unique=$false},
    @{element="status"; label="Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013307"; display=$false; unique=$false},
    @{element="approval_status"; label="Approval Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013308"; display=$false; unique=$false},
    @{element="provisioned_date"; label="Provisioned Date"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013309"; display=$false; unique=$false},
    @{element="decommission_date"; label="Decommission Date"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013310"; display=$false; unique=$false},
    @{element="resource_identifiers"; label="Resource Identifiers"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013311"; display=$false; unique=$false},
    @{element="access_url"; label="Access URL"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013312"; display=$false; unique=$false},
    @{element="cost_center"; label="Cost Center"; type="string"; reference=""; mandatory=$false; max_length="50"; sys_id="0a6613e4c37c0390f6ebf8ddd4013313"; display=$false; unique=$false}
)

foreach ($field in $envFields) {
    Create-Field "u_idp_environment_request" $field
    $totalFiles++
}

# Environment Type choices
$envTypeChoices = @(
    @{value="development"; label="Development"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013320"},
    @{value="staging"; label="Staging"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013321"},
    @{value="production"; label="Production"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013322"}
)
foreach ($choice in $envTypeChoices) {
    Create-Choice "u_idp_environment_request" "environment_type" $choice
    $totalFiles++
}

# Status choices
$envStatusChoices = @(
    @{value="requested"; label="Requested"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013330"},
    @{value="provisioning"; label="Provisioning"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013331"},
    @{value="active"; label="Active"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013332"},
    @{value="failed"; label="Failed"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013333"},
    @{value="decommissioned"; label="Decommissioned"; sequence=500; sys_id="0a6613e4c37c0390f6ebf8ddd4013334"}
)
foreach ($choice in $envStatusChoices) {
    Create-Choice "u_idp_environment_request" "status" $choice
    $totalFiles++
}

# Approval Status choices
$approvalChoices = @(
    @{value="pending"; label="Pending"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013340"},
    @{value="approved"; label="Approved"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013341"},
    @{value="rejected"; label="Rejected"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013342"}
)
foreach ($choice in $approvalChoices) {
    Create-Choice "u_idp_environment_request" "approval_status" $choice
    $totalFiles++
}

Write-Host "Environment Requests table complete: $($envFields.Count) fields + $($envTypeChoices.Count + $envStatusChoices.Count + $approvalChoices.Count) choices" -ForegroundColor Green

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Total files created: $totalFiles" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Made with Bob
