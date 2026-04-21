{{
    config(
        materialized='ephemeral'
    )
}}
select * FROM {{ source('s2', 'employee') }}

