with source as (
    select * from {{ source('raw', 'orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        status as order_status,
        payment_method,
        total_amount,
        cast(order_date as timestamp) as ordered_at,
        subtotal,
        tax_amount,
        shipping_cost,
        discount_amount,
        currency,
        shipping_address_id,
        billing_address_id,
        coupon_code
    from source
)

select * from renamed