SELECT
    id,
    name,
    vip_level,
    price,
    duration_days,
    post_limit,
    service_type
FROM dbo.packages
ORDER BY vip_level, id;