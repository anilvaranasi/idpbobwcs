# PowerShell script to create remaining Project table fields

$fields = @(
    @{element="team"; label="Team"; type="reference"; reference="sys_user_group"; sys_id="0a6613e4c37c0390f6ebf8ddd4013104"},
    @{element="repository_url"; label="Repository URL"; type="url"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013105"},
    @{element="environments"; label="Environments"; type="string"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013106"},
    @{element="pipelines"; label="Pipelines"; type="string"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013107"},
    @{element="status"; label="Status"; type="choice"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013108"},
    @{element="created_date"; label="Created Date"; type="glide_date_time"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013109"},
    @{element="tags"; label="Tags"; type="string"; reference=""; sys_id="0a6613e4c37c0390f6ebf8ddd4013110"}
)

$outputDir = "926613e4c37c0390f6ebf8ddd401313e/update/sys_dictionary"

foreach ($field in $fields) {
    $isReference = $field.type -eq "reference"
    $isChoice = $field.type -eq "choice"
    $isUrl = $field.type -eq "url"
    $isDateTime = $field.type -eq "glide_date_time"
    
    $internalType = $field.type
    $typeDisplay = switch ($field.type) {
        "reference" { "Reference" }
        "url" { "URL" }
        "choice" { "Choice" }
        "glide_date_time" { "Date/Time" }
        default { "String" }
    }
    
    if ($isChoice) { $internalType = "string" }
    
    $maxLength = if ($isReference) { "32" } elseif ($isUrl) { "1024" } elseif ($isDateTime) { "40" } else { "500" }
    $choice = if ($isChoice) { "3" } else { "0" }
    $elementRef = if ($isReference) { "true" } else { "false" }
    $attributes = if ($isUrl) { "encode_utf8=false" } else { "" }
    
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
        <display>false</display>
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
        <mandatory>false</mandatory>
        <max_length>$maxLength</max_length>
        <name>u_idp_project</name>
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
        <sys_created_on>2026-05-14 15:40:00</sys_created_on>
        <sys_id>$($field.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$($field.label)</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_dictionary_u_idp_project_$($field.element)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 15:40:00</sys_updated_on>
        <table_reference>false</table_reference>
        <text_index>false</text_index>
        <unique>false</unique>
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
    
    $filename = "$outputDir/sys_dictionary_u_idp_project_$($field.element).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

Write-Host "`nGenerated $($fields.Count) dictionary field files for u_idp_project table"

# Made with Bob
