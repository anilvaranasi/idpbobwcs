# Script to create remaining 6 IDP tables (Golden Path, Pipeline, Resource, Secret, Dashboard, Security Scan, Compliance)

$timestamp = "2026-05-14 16:01:00"
$package = "926613e4c37c0390f6ebf8ddd401313e"
$scope = "x_146833_idpkiroq"

# Helper functions (same as before)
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
Write-Host "Creating Remaining 6 IDP Tables" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$totalFiles = 0

# TABLE 4: Golden Path Templates (u_idp_golden_path)
Write-Host "`n[4/10] Creating Golden Path Templates Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_golden_path" "IDP Golden Path" "0a6613e4c37c0390f6ebf8ddd4013400"
$totalFiles++

$goldenFields = @(
    @{element="name"; label="Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013401"; display=$true; unique=$false},
    @{element="description"; label="Description"; type="string"; reference=""; mandatory=$false; max_length="1000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013402"; display=$false; unique=$false},
    @{element="workflow_type"; label="Workflow Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013403"; display=$false; unique=$false},
    @{element="template_content"; label="Template Content"; type="json"; reference=""; mandatory=$false; max_length="8000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013404"; display=$false; unique=$false},
    @{element="parameters"; label="Parameters"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013405"; display=$false; unique=$false},
    @{element="prerequisites"; label="Prerequisites"; type="string"; reference=""; mandatory=$false; max_length="1000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013406"; display=$false; unique=$false},
    @{element="steps"; label="Steps"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013407"; display=$false; unique=$false},
    @{element="integrations"; label="Integrations"; type="string"; reference=""; mandatory=$false; max_length="500"; sys_id="0a6613e4c37c0390f6ebf8ddd4013408"; display=$false; unique=$false},
    @{element="security_controls"; label="Security Controls"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013409"; display=$false; unique=$false},
    @{element="compliance_requirements"; label="Compliance Requirements"; type="string"; reference=""; mandatory=$false; max_length="500"; sys_id="0a6613e4c37c0390f6ebf8ddd4013410"; display=$false; unique=$false}
)

foreach ($field in $goldenFields) {
    Create-Field "u_idp_golden_path" $field
    $totalFiles++
}

$workflowTypeChoices = @(
    @{value="cicd"; label="CI/CD"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013420"},
    @{value="infrastructure"; label="Infrastructure"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013421"},
    @{value="application"; label="Application"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013422"}
)
foreach ($choice in $workflowTypeChoices) {
    Create-Choice "u_idp_golden_path" "workflow_type" $choice
    $totalFiles++
}

Write-Host "Golden Path table complete: $($goldenFields.Count) fields + $($workflowTypeChoices.Count) choices" -ForegroundColor Green

# TABLE 5: Deployment Pipelines (u_idp_pipeline)
Write-Host "`n[5/10] Creating Deployment Pipelines Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_pipeline" "IDP Pipeline" "0a6613e4c37c0390f6ebf8ddd4013500"
$totalFiles++

$pipelineFields = @(
    @{element="pipeline_name"; label="Pipeline Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013501"; display=$true; unique=$false},
    @{element="project"; label="Project"; type="reference"; reference="u_idp_project"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013502"; display=$false; unique=$false},
    @{element="source_repository"; label="Source Repository"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013503"; display=$false; unique=$false},
    @{element="branch"; label="Branch"; type="string"; reference=""; mandatory=$false; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013504"; display=$false; unique=$false},
    @{element="pipeline_config"; label="Pipeline Config"; type="json"; reference=""; mandatory=$false; max_length="8000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013505"; display=$false; unique=$false},
    @{element="stages"; label="Stages"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013506"; display=$false; unique=$false},
    @{element="status"; label="Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013507"; display=$false; unique=$false},
    @{element="last_run"; label="Last Run"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013508"; display=$false; unique=$false},
    @{element="success_rate"; label="Success Rate"; type="decimal"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013509"; display=$false; unique=$false},
    @{element="average_duration"; label="Average Duration (seconds)"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013510"; display=$false; unique=$false}
)

foreach ($field in $pipelineFields) {
    Create-Field "u_idp_pipeline" $field
    $totalFiles++
}

$pipelineStatusChoices = @(
    @{value="active"; label="Active"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013520"},
    @{value="paused"; label="Paused"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013521"},
    @{value="failed"; label="Failed"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013522"}
)
foreach ($choice in $pipelineStatusChoices) {
    Create-Choice "u_idp_pipeline" "status" $choice
    $totalFiles++
}

Write-Host "Pipeline table complete: $($pipelineFields.Count) fields + $($pipelineStatusChoices.Count) choices" -ForegroundColor Green

# TABLE 6: Resource Inventory (u_idp_resource)
Write-Host "`n[6/10] Creating Resource Inventory Table..." -ForegroundColor Yellow
Create-TableDefinition "u_idp_resource" "IDP Resource" "0a6613e4c37c0390f6ebf8ddd4013600"
$totalFiles++

$resourceFields = @(
    @{element="resource_id"; label="Resource ID"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013601"; display=$true; unique=$false},
    @{element="resource_type"; label="Resource Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013602"; display=$false; unique=$false},
    @{element="provider"; label="Provider"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013603"; display=$false; unique=$false},
    @{element="environment"; label="Environment"; type="reference"; reference="u_idp_environment_request"; mandatory=$false; max_length="32"; sys_id="0a6613e4c37c0390f6ebf8ddd4013604"; display=$false; unique=$false},
    @{element="status"; label="Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013605"; display=$false; unique=$false},
    @{element="region"; label="Region"; type="string"; reference=""; mandatory=$false; max_length="50"; sys_id="0a6613e4c37c0390f6ebf8ddd4013606"; display=$false; unique=$false},
    @{element="cost"; label="Cost"; type="decimal"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013607"; display=$false; unique=$false},
    @{element="tags"; label="Tags"; type="json"; reference=""; mandatory=$false; max_length="4000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013608"; display=$false; unique=$false},
    @{element="created_date"; label="Created Date"; type="glide_date_time"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013609"; display=$false; unique=$false}
)

foreach ($field in $resourceFields) {
    Create-Field "u_idp_resource" $field
    $totalFiles++
}

$resourceTypeChoices = @(
    @{value="compute"; label="Compute"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013620"},
    @{value="storage"; label="Storage"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013621"},
    @{value="database"; label="Database"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013622"},
    @{value="network"; label="Network"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013623"}
)
foreach ($choice in $resourceTypeChoices) {
    Create-Choice "u_idp_resource" "resource_type" $choice
    $totalFiles++
}

$providerChoices = @(
    @{value="aws"; label="AWS"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013630"},
    @{value="azure"; label="Azure"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013631"},
    @{value="gcp"; label="GCP"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013632"},
    @{value="on-premise"; label="On-Premise"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013633"}
)
foreach ($choice in $providerChoices) {
    Create-Choice "u_idp_resource" "provider" $choice
    $totalFiles++
}

$resourceStatusChoices = @(
    @{value="running"; label="Running"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013640"},
    @{value="stopped"; label="Stopped"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013641"},
    @{value="terminated"; label="Terminated"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013642"}
)
foreach ($choice in $resourceStatusChoices) {
    Create-Choice "u_idp_resource" "status" $choice
    $totalFiles++
}

Write-Host "Resource table complete: $($resourceFields.Count) fields + $($resourceTypeChoices.Count + $providerChoices.Count + $resourceStatusChoices.Count) choices" -ForegroundColor Green

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Part 1 Complete - Total files created: $totalFiles" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Made with Bob
