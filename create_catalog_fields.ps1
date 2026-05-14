# PowerShell script to create Platform Catalog table fields

$fields = @(
    @{element="name"; label="Name"; type="string"; reference=""; mandatory=$true; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013201"; display=$true},
    @{element="description"; label="Description"; type="string"; reference=""; mandatory=$false; max_length="1000"; sys_id="0a6613e4c37c0390f6ebf8ddd4013202"; display=$false},
    @{element="category"; label="Category"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013203"; display=$false},
    @{element="template_type"; label="Template Type"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013204"; display=$false},
    @{element="documentation_url"; label="Documentation URL"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013205"; display=$false},
    @{element="source_repository"; label="Source Repository"; type="url"; reference=""; mandatory=$false; max_length="1024"; sys_id="0a6613e4c37c0390f6ebf8ddd4013206"; display=$false},
    @{element="owner_team"; label="Owner Team"; type="string"; reference=""; mandatory=$false; max_length="100"; sys_id="0a6613e4c37c0390f6ebf8ddd4013207"; display=$false},
    @{element="status"; label="Status"; type="choice"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013208"; display=$false},
    @{element="version"; label="Version"; type="string"; reference=""; mandatory=$false; max_length="20"; sys_id="0a6613e4c37c0390f6ebf8ddd4013209"; display=$false},
    @{element="estimated_provision_time"; label="Estimated Provision Time (minutes)"; type="integer"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013210"; display=$false},
    @{element="cost_estimate"; label="Cost Estimate"; type="decimal"; reference=""; mandatory=$false; max_length="40"; sys_id="0a6613e4c37c0390f6ebf8ddd4013211"; display=$false},
    @{element="compliance_tags"; label="Compliance Tags"; type="string"; reference=""; mandatory=$false; max_length="500"; sys_id="0a6613e4c37c0390f6ebf8ddd4013212"; display=$false}
)

$outputDir = "926613e4c37c0390f6ebf8ddd401313e/update/sys_dictionary"

foreach ($field in $fields) {
    $isReference = $field.type -eq "reference"
    $isChoice = $field.type -eq "choice"
    $isUrl = $field.type -eq "url"
    $isInteger = $field.type -eq "integer"
    $isDecimal = $field.type -eq "decimal"
    
    $internalType = $field.type
    $typeDisplay = switch ($field.type) {
        "reference" { "Reference" }
        "url" { "URL" }
        "choice" { "Choice" }
        "integer" { "Integer" }
        "decimal" { "Decimal" }
        default { "String" }
    }
    
    if ($isChoice) { $internalType = "string" }
    
    $choice = if ($isChoice) { "3" } else { "0" }
    $elementRef = if ($isReference) { "true" } else { "false" }
    $attributes = if ($isUrl) { "encode_utf8=false" } else { "" }
    $displayValue = if ($field.display) { "true" } else { "false" }
    $mandatoryValue = if ($field.mandatory) { "true" } else { "false" }
    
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
        <name>u_idp_platform_catalog</name>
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
        <sys_created_on>2026-05-14 15:58:00</sys_created_on>
        <sys_id>$($field.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$($field.label)</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_dictionary_u_idp_platform_catalog_$($field.element)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 15:58:00</sys_updated_on>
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
    
    $filename = "$outputDir/sys_dictionary_u_idp_platform_catalog_$($field.element).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

Write-Host "`nGenerated $($fields.Count) dictionary field files for u_idp_platform_catalog table"

# Now create choice lists
$choiceDir = "926613e4c37c0390f6ebf8ddd401313e/update/sys_choice"

# Category choices
$categoryChoices = @(
    @{value="compute"; label="Compute"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013220"},
    @{value="storage"; label="Storage"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013221"},
    @{value="database"; label="Database"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013222"},
    @{value="cicd"; label="CI/CD"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013223"},
    @{value="monitoring"; label="Monitoring"; sequence=500; sys_id="0a6613e4c37c0390f6ebf8ddd4013224"},
    @{value="security"; label="Security"; sequence=600; sys_id="0a6613e4c37c0390f6ebf8ddd4013225"}
)

foreach ($choice in $categoryChoices) {
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_choice">
    <sys_choice action="INSERT_OR_UPDATE">
        <dependent_value/>
        <element>category</element>
        <hint/>
        <inactive>false</inactive>
        <label>$($choice.label)</label>
        <language>en</language>
        <name>u_idp_platform_catalog</name>
        <sequence>$($choice.sequence)</sequence>
        <sys_class_name>sys_choice</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>2026-05-14 15:58:00</sys_created_on>
        <sys_id>$($choice.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>u_idp_platform_catalog.category</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_choice_u_idp_platform_catalog_category_$($choice.value)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 15:58:00</sys_updated_on>
        <value>$($choice.value)</value>
    </sys_choice>
</record_update>
"@
    $filename = "$choiceDir/sys_choice_u_idp_platform_catalog_category_$($choice.value).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

# Template Type choices
$templateChoices = @(
    @{value="serverless"; label="Serverless"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013230"},
    @{value="container"; label="Container"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013231"},
    @{value="vm"; label="Virtual Machine"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013232"},
    @{value="pipeline"; label="Pipeline"; sequence=400; sys_id="0a6613e4c37c0390f6ebf8ddd4013233"},
    @{value="infrastructure"; label="Infrastructure"; sequence=500; sys_id="0a6613e4c37c0390f6ebf8ddd4013234"}
)

foreach ($choice in $templateChoices) {
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_choice">
    <sys_choice action="INSERT_OR_UPDATE">
        <dependent_value/>
        <element>template_type</element>
        <hint/>
        <inactive>false</inactive>
        <label>$($choice.label)</label>
        <language>en</language>
        <name>u_idp_platform_catalog</name>
        <sequence>$($choice.sequence)</sequence>
        <sys_class_name>sys_choice</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>2026-05-14 15:58:00</sys_created_on>
        <sys_id>$($choice.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>u_idp_platform_catalog.template_type</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_choice_u_idp_platform_catalog_template_type_$($choice.value)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 15:58:00</sys_updated_on>
        <value>$($choice.value)</value>
    </sys_choice>
</record_update>
"@
    $filename = "$choiceDir/sys_choice_u_idp_platform_catalog_template_type_$($choice.value).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

# Status choices
$statusChoices = @(
    @{value="active"; label="Active"; sequence=100; sys_id="0a6613e4c37c0390f6ebf8ddd4013240"},
    @{value="deprecated"; label="Deprecated"; sequence=200; sys_id="0a6613e4c37c0390f6ebf8ddd4013241"},
    @{value="beta"; label="Beta"; sequence=300; sys_id="0a6613e4c37c0390f6ebf8ddd4013242"}
)

foreach ($choice in $statusChoices) {
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_choice">
    <sys_choice action="INSERT_OR_UPDATE">
        <dependent_value/>
        <element>status</element>
        <hint/>
        <inactive>false</inactive>
        <label>$($choice.label)</label>
        <language>en</language>
        <name>u_idp_platform_catalog</name>
        <sequence>$($choice.sequence)</sequence>
        <sys_class_name>sys_choice</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>2026-05-14 15:58:00</sys_created_on>
        <sys_id>$($choice.sys_id)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>u_idp_platform_catalog.status</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_choice_u_idp_platform_catalog_status_$($choice.value)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 15:58:00</sys_updated_on>
        <value>$($choice.value)</value>
    </sys_choice>
</record_update>
"@
    $filename = "$choiceDir/sys_choice_u_idp_platform_catalog_status_$($choice.value).xml"
    $xml | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

Write-Host "`nGenerated all choice lists for u_idp_platform_catalog table"
Write-Host "Total files created: $($fields.Count) fields + 14 choices = $($fields.Count + 14) files"

# Made with Bob
