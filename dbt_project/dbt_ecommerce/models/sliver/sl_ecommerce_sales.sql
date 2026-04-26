{{ config(matrialized='table') }}

with cleaned as (
    SELECT
        transaction_id,
        cast(order_date as date) as order_date,
        customer_id,
        customer_name,
        case 
            when country in ('US', 'UK', 'IN', 'DE', 'FR', 'CA', 'AU') then country
            else 'Unknown'
        end as country,
        product_id,
        product_categories,
        case
            when quantity > 0 then quantity 
            else 1
        end as quantity,
        case
            when price > 0 then price
            else 0
        end as price,
        order_status
    FROM  {{ ref('br_ecommerce_sales') }}  
    WHERE customer_id IS NOT NULL 
        AND cast(order_date as date) <= CURRENT_DATE 
),

deduplicated as (
    SELECT * , 
        row_number() over (partition by transaction_id order by order_date desc) as rn
    FROM cleaned
)

SELECT *
FROM deduplicated
WHERE rn = 1 
