{{
    config(
        materialized='ephemeral'
    )
}}
SELECT 
    emp_id,
    emp_name,
    basic_salary,
    da,
    years_of_service,

    -- Gross Salary
    (basic_salary + da) AS gross_salary,

    -- PF
    {{ calculate_pf('basic_salary') }} AS pf,

    -- Tax
    {{ calculate_tax('gross_salary') }} AS tax,

    -- Gratuity
    {{ calculate_gratuity('basic_salary', 'da', 'years_of_service') }} AS gratuity

FROM {{ ref('stg_employee') }}
