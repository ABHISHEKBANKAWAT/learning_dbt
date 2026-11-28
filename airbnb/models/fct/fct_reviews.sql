{{
    config(
        materialized = 'incremental',
        on_schema_change = 'fail'
    )
}}

with src_reviews as (
    select * from {{ref("airbnb", "src_reviews")}}
)

Select * from src_reviews 
where review_text is not  null 
{%if is_incremental() %}
    AND review_date >  (Select max(review_date) from {{this}})
{% endif %}