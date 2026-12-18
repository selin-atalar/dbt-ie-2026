with source as (
    select * from {{ source('raw', 'products') }}
),

renamed as (
    select
        product_id,
        product_name,
        category_id,
        supplier_id,
        price,
        cost,
        weight_kg,
        dimensions_cm,
        description,
        sku,
        barcode,
        status as product_status,
        cast(created_date as date) as created_on,
        is_featured
    from source
)

select * from renamed