{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}
    {%- set is_branch = env_var('DAGSTER_CLOUD_IS_BRANCH_DEPLOYMENT', '0') == '1' -%}
    {%- set deployment_name = env_var('DAGSTER_CLOUD_DEPLOYMENT_NAME', '') -%}

    {%- if is_branch -%}
        {%- set safe_id = deployment_name | replace('-', '_') | replace('/', '_') | lower -%}
        {%- if custom_schema_name is none -%}
            branch_{{ safe_id }}_{{ default_schema | trim }}
        {%- else -%}
            branch_{{ safe_id }}_{{ custom_schema_name | trim }}
        {%- endif -%}

    {%- elif custom_schema_name is none -%}
        {{ default_schema }}

    {%- else -%}
        {{ default_schema }}_{{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}