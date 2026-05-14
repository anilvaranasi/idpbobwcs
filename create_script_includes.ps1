# PowerShell script to create all IDP Script Includes
# Phase 2: Business Logic Layer

$baseDir = "926613e4c37c0390f6ebf8ddd401313e/update/sys_script_include"

# Script Include configurations
$scriptIncludes = @(
    @{
        Name = "IDPCatalogEngine"
        Table = "u_idp_platform_catalog"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015001"
        Description = "Business logic engine for Platform Catalog management. Handles catalog items, templates, and service offerings."
        EntityName = "catalog item"
        EntityNamePlural = "catalog items"
        NameField = "name"
        SearchFields = @("name", "description", "category")
        UniqueField = "name"
    },
    @{
        Name = "IDPEnvironmentEngine"
        Table = "u_idp_environment_request"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015002"
        Description = "Business logic engine for Environment Request management. Handles provisioning, lifecycle, and resource tracking."
        EntityName = "environment"
        EntityNamePlural = "environments"
        NameField = "request_number"
        SearchFields = @("request_number", "project_name", "environment_type")
        UniqueField = "request_number"
    },
    @{
        Name = "IDPGoldenPathEngine"
        Table = "u_idp_golden_path"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015003"
        Description = "Business logic engine for Golden Path Template management. Handles workflow templates and best practices."
        EntityName = "golden path"
        EntityNamePlural = "golden paths"
        NameField = "name"
        SearchFields = @("name", "description", "workflow_type")
        UniqueField = "name"
    },
    @{
        Name = "IDPPipelineEngine"
        Table = "u_idp_pipeline"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015004"
        Description = "Business logic engine for Pipeline management. Handles CI/CD pipelines, executions, and metrics."
        EntityName = "pipeline"
        EntityNamePlural = "pipelines"
        NameField = "pipeline_name"
        SearchFields = @("pipeline_name", "source_repository", "branch")
        UniqueField = "pipeline_name"
    },
    @{
        Name = "IDPResourceEngine"
        Table = "u_idp_resource"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015005"
        Description = "Business logic engine for Resource Inventory management. Handles cloud resources, costs, and tracking."
        EntityName = "resource"
        EntityNamePlural = "resources"
        NameField = "resource_id"
        SearchFields = @("resource_id", "resource_type", "provider")
        UniqueField = "resource_id"
    },
    @{
        Name = "IDPSecretEngine"
        Table = "u_idp_secret"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015006"
        Description = "Business logic engine for Secrets Management. Handles credentials, rotation policies, and vault integration."
        EntityName = "secret"
        EntityNamePlural = "secrets"
        NameField = "secret_name"
        SearchFields = @("secret_name", "secret_type", "vault_path")
        UniqueField = "secret_name"
    },
    @{
        Name = "IDPDashboardEngine"
        Table = "u_idp_dashboard"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015007"
        Description = "Business logic engine for Dashboard management. Handles observability dashboards and monitoring tools."
        EntityName = "dashboard"
        EntityNamePlural = "dashboards"
        NameField = "dashboard_name"
        SearchFields = @("dashboard_name", "dashboard_type", "tool")
        UniqueField = "dashboard_name"
    },
    @{
        Name = "IDPSecurityScanEngine"
        Table = "u_idp_security_scan"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015008"
        Description = "Business logic engine for Security Scan management. Handles vulnerability scans, results, and remediation tracking."
        EntityName = "security scan"
        EntityNamePlural = "security scans"
        NameField = "scan_id"
        SearchFields = @("scan_id", "scan_type", "status")
        UniqueField = "scan_id"
    },
    @{
        Name = "IDPComplianceEngine"
        Table = "u_idp_compliance"
        SysId = "0a6613e4c37c0390f6ebf8ddd4015009"
        Description = "Business logic engine for Compliance Policy management. Handles policies, validation, and enforcement."
        EntityName = "compliance policy"
        EntityNamePlural = "compliance policies"
        NameField = "policy_name"
        SearchFields = @("policy_name", "policy_type", "enforcement_level")
        UniqueField = "policy_name"
    }
)

function Create-ScriptInclude {
    param($config)
    
    $searchFieldsStr = ($config.SearchFields | ForEach-Object { "'$_'" }) -join ", "
    
    $content = @"
<?xml version="1.0" encoding="UTF-8"?>
<record_update table="sys_script_include">
    <sys_script_include action="INSERT_OR_UPDATE">
        <access>package_private</access>
        <active>true</active>
        <api_name>x_146833_idpkiroq.$($config.Name)</api_name>
        <caller_access/>
        <client_callable>false</client_callable>
        <description>$($config.Description)</description>
        <name>$($config.Name)</name>
        <script><![CDATA[var $($config.Name) = Class.create();
$($config.Name).prototype = {
    initialize: function() {
        this.tableName = '$($config.Table)';
        this.logger = new GSLog('x_146833_idpkiroq.$($config.Name)', '$($config.Name)');
    },

    /**
     * Get all $($config.EntityNamePlural) with optional filtering
     * @param {Object} filters - Filter criteria
     * @param {Number} limit - Maximum number of records to return
     * @param {Number} offset - Number of records to skip
     * @returns {Object} - {success: boolean, data: array, count: number, message: string}
     */
    getAll: function(filters, limit, offset) {
        try {
            var gr = new GlideRecord(this.tableName);
            
            // Apply filters dynamically
            if (filters) {
                for (var key in filters) {
                    if (filters.hasOwnProperty(key) && filters[key]) {
                        gr.addQuery(key, filters[key]);
                    }
                }
            }
            
            // Get total count
            gr.query();
            var totalCount = gr.getRowCount();
            
            // Apply pagination
            if (limit) {
                gr.setLimit(limit);
            }
            if (offset) {
                gr.setOffset(offset);
            }
            
            gr.orderByDesc('sys_created_on');
            gr.query();
            
            var records = [];
            while (gr.next()) {
                records.push(this._serialize(gr));
            }
            
            return {
                success: true,
                data: records,
                count: totalCount,
                message: '$($config.EntityNamePlural) retrieved successfully'
            };
        } catch (e) {
            this.logger.error('Error getting $($config.EntityNamePlural): ' + e.message);
            return {
                success: false,
                data: [],
                count: 0,
                message: 'Error retrieving $($config.EntityNamePlural): ' + e.message
            };
        }
    },

    /**
     * Get a single $($config.EntityName) by sys_id
     * @param {String} sysId - Record sys_id
     * @returns {Object} - {success: boolean, data: object, message: string}
     */
    get: function(sysId) {
        try {
            if (!sysId) {
                return {
                    success: false,
                    data: null,
                    message: 'sys_id is required'
                };
            }
            
            var gr = new GlideRecord(this.tableName);
            if (gr.get(sysId)) {
                return {
                    success: true,
                    data: this._serialize(gr),
                    message: '$($config.EntityName) retrieved successfully'
                };
            } else {
                return {
                    success: false,
                    data: null,
                    message: '$($config.EntityName) not found'
                };
            }
        } catch (e) {
            this.logger.error('Error getting $($config.EntityName): ' + e.message);
            return {
                success: false,
                data: null,
                message: 'Error retrieving $($config.EntityName): ' + e.message
            };
        }
    },

    /**
     * Create a new $($config.EntityName)
     * @param {Object} data - Record data
     * @returns {Object} - {success: boolean, data: object, message: string}
     */
    create: function(data) {
        try {
            // Validate required fields
            var validation = this._validate(data, true);
            if (!validation.valid) {
                return {
                    success: false,
                    data: null,
                    message: validation.message
                };
            }
            
            // Check for duplicates if unique field exists
            if (data.$($config.NameField)) {
                var checkGr = new GlideRecord(this.tableName);
                checkGr.addQuery('$($config.NameField)', data.$($config.NameField));
                checkGr.query();
                if (checkGr.hasNext()) {
                    return {
                        success: false,
                        data: null,
                        message: '$($config.EntityName) with this $($config.NameField) already exists'
                    };
                }
            }
            
            // Create record
            var gr = new GlideRecord(this.tableName);
            gr.initialize();
            
            // Set all fields from data
            for (var field in data) {
                if (data.hasOwnProperty(field) && data[field] !== undefined) {
                    gr.setValue(field, data[field]);
                }
            }
            
            var sysId = gr.insert();
            
            if (sysId) {
                this.logger.info('$($config.EntityName) created: ' + sysId);
                return {
                    success: true,
                    data: this._serialize(gr),
                    message: '$($config.EntityName) created successfully'
                };
            } else {
                return {
                    success: false,
                    data: null,
                    message: 'Failed to create $($config.EntityName)'
                };
            }
        } catch (e) {
            this.logger.error('Error creating $($config.EntityName): ' + e.message);
            return {
                success: false,
                data: null,
                message: 'Error creating $($config.EntityName): ' + e.message
            };
        }
    },

    /**
     * Update an existing $($config.EntityName)
     * @param {String} sysId - Record sys_id
     * @param {Object} data - Updated data
     * @returns {Object} - {success: boolean, data: object, message: string}
     */
    update: function(sysId, data) {
        try {
            if (!sysId) {
                return {
                    success: false,
                    data: null,
                    message: 'sys_id is required'
                };
            }
            
            var gr = new GlideRecord(this.tableName);
            if (!gr.get(sysId)) {
                return {
                    success: false,
                    data: null,
                    message: '$($config.EntityName) not found'
                };
            }
            
            // Validate data
            var validation = this._validate(data, false);
            if (!validation.valid) {
                return {
                    success: false,
                    data: null,
                    message: validation.message
                };
            }
            
            // Update fields
            for (var field in data) {
                if (data.hasOwnProperty(field) && data[field] !== undefined) {
                    gr.setValue(field, data[field]);
                }
            }
            
            gr.update();
            
            this.logger.info('$($config.EntityName) updated: ' + sysId);
            return {
                success: true,
                data: this._serialize(gr),
                message: '$($config.EntityName) updated successfully'
            };
        } catch (e) {
            this.logger.error('Error updating $($config.EntityName): ' + e.message);
            return {
                success: false,
                data: null,
                message: 'Error updating $($config.EntityName): ' + e.message
            };
        }
    },

    /**
     * Delete a $($config.EntityName)
     * @param {String} sysId - Record sys_id
     * @returns {Object} - {success: boolean, message: string}
     */
    delete: function(sysId) {
        try {
            if (!sysId) {
                return {
                    success: false,
                    message: 'sys_id is required'
                };
            }
            
            var gr = new GlideRecord(this.tableName);
            if (!gr.get(sysId)) {
                return {
                    success: false,
                    message: '$($config.EntityName) not found'
                };
            }
            
            gr.deleteRecord();
            
            this.logger.info('$($config.EntityName) deleted: ' + sysId);
            return {
                success: true,
                message: '$($config.EntityName) deleted successfully'
            };
        } catch (e) {
            this.logger.error('Error deleting $($config.EntityName): ' + e.message);
            return {
                success: false,
                message: 'Error deleting $($config.EntityName): ' + e.message
            };
        }
    },

    /**
     * Search $($config.EntityNamePlural)
     * @param {String} query - Search query
     * @param {Number} limit - Maximum number of results
     * @returns {Object} - {success: boolean, data: array, message: string}
     */
    search: function(query, limit) {
        try {
            if (!query) {
                return {
                    success: false,
                    data: [],
                    message: 'Search query is required'
                };
            }
            
            var gr = new GlideRecord(this.tableName);
            var searchFields = [$searchFieldsStr];
            
            // Build OR query for all search fields
            for (var i = 0; i < searchFields.length; i++) {
                if (i === 0) {
                    gr.addQuery(searchFields[i], 'CONTAINS', query);
                } else {
                    gr.addOrCondition(searchFields[i], 'CONTAINS', query);
                }
            }
            
            if (limit) {
                gr.setLimit(limit);
            }
            
            gr.orderBy('$($config.NameField)');
            gr.query();
            
            var records = [];
            while (gr.next()) {
                records.push(this._serialize(gr));
            }
            
            return {
                success: true,
                data: records,
                message: 'Search completed successfully'
            };
        } catch (e) {
            this.logger.error('Error searching $($config.EntityNamePlural): ' + e.message);
            return {
                success: false,
                data: [],
                message: 'Error searching $($config.EntityNamePlural): ' + e.message
            };
        }
    },

    /**
     * Serialize GlideRecord to object
     * @private
     */
    _serialize: function(gr) {
        var obj = {};
        var fields = gr.getFields();
        
        for (var i = 0; i < fields.size(); i++) {
            var field = fields.get(i);
            var fieldName = field.getName();
            obj[fieldName] = gr.getValue(fieldName);
            
            // Add display value for reference fields
            if (field.getED().isReference()) {
                obj[fieldName + '_display'] = gr.getDisplayValue(fieldName);
            }
        }
        
        return obj;
    },

    /**
     * Validate data
     * @private
     */
    _validate: function(data, isCreate) {
        if (isCreate && !data.$($config.NameField)) {
            return {
                valid: false,
                message: '$($config.NameField) is required'
            };
        }
        
        return {
            valid: true,
            message: 'Validation passed'
        };
    },

    type: '$($config.Name)'
};]]></script>
        <sys_class_name>sys_script_include</sys_class_name>
        <sys_created_by>admin</sys_created_by>
        <sys_created_on>2026-05-14 16:45:00</sys_created_on>
        <sys_id>$($config.SysId)</sys_id>
        <sys_mod_count>0</sys_mod_count>
        <sys_name>$($config.Name)</sys_name>
        <sys_package display_value="IDP Kiroq" source="x_146833_idpkiroq">926613e4c37c0390f6ebf8ddd401313e</sys_package>
        <sys_policy/>
        <sys_scope display_value="IDP Kiroq">926613e4c37c0390f6ebf8ddd401313e</sys_scope>
        <sys_update_name>sys_script_include_$($config.SysId)</sys_update_name>
        <sys_updated_by>admin</sys_updated_by>
        <sys_updated_on>2026-05-14 16:45:00</sys_updated_on>
    </sys_script_include>
</record_update>
"@

    $fileName = "sys_script_include_$($config.Name).xml"
    $filePath = Join-Path $baseDir $fileName
    
    $content | Out-File -FilePath $filePath -Encoding UTF8
    Write-Host "✅ Created: $fileName" -ForegroundColor Green
}

# Create all Script Includes
Write-Host "`n🚀 Creating IDP Script Includes..." -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Cyan

foreach ($config in $scriptIncludes) {
    Create-ScriptInclude -config $config
}

Write-Host "`n✅ All Script Includes created successfully!" -ForegroundColor Green
Write-Host "📊 Total files created: $($scriptIncludes.Count)" -ForegroundColor Yellow
Write-Host "📁 Location: $baseDir" -ForegroundColor Yellow

# Made with Bob
