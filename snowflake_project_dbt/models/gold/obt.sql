
{% set configs = [
    {
        'table': 'AIRBNB.SILVER.SILVER_BOOKINGS',
        'columns': 'SILVER_BOOKINGS.*',
        'alias': 'SILVER_BOOKINGS'
    },
    {
        'table': 'AIRBNB.SILVER.SILVER_LISTINGS',
        'columns': 'SILVER_LISTINGS.property_type, SILVER_LISTINGS.room_type, SILVER_LISTINGS.city, SILVER_LISTINGS.country, SILVER_LISTINGS.accommodates, SILVER_LISTINGS.bedrooms, SILVER_LISTINGS.bathrooms, SILVER_LISTINGS.price_per_night, SILVER_LISTINGS.price_per_night_tag, SILVER_LISTINGS.created_at AS listing_created_at',
        'alias': 'SILVER_LISTINGS',
        'join_condition': 'SILVER_BOOKINGS.listing_id = SILVER_LISTINGS.listing_id'
    },
    {
        'table': 'AIRBNB.SILVER.SILVER_HOSTS',
        'columns': 'SILVER_HOSTS.host_id, SILVER_HOSTS.host_name, SILVER_HOSTS.host_since, SILVER_HOSTS.is_superhost, SILVER_HOSTS.response_rate, SILVER_HOSTS.response_rate_quality, SILVER_HOSTS.created_at AS host_created_at',
        'alias': 'SILVER_HOSTS',
        'join_condition': 'SILVER_LISTINGS.host_id = SILVER_HOSTS.host_id'
    }
] %}

SELECT
{% for c in configs %}
    {{ c['columns'] }}{% if not loop.last %},{% endif %}
{% endfor %}
FROM
{% for c in configs %}
    {% if loop.first %}
        {{ c['table'] }} AS {{ c['alias'] }}
    {% else %}
        LEFT JOIN {{ c['table'] }} AS {{ c['alias'] }}
            ON {{ c['join_condition'] }}
    {% endif %}
{% endfor %}
