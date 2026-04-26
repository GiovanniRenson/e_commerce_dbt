{{ config(matrialized='view') }}

SELECT * 
FROM  {{ ref('ecommerce_sales')}}
