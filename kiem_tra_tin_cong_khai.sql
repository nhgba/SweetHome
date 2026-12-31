USE SweetHome;
GO

-- Chỉ đọc dữ liệu; không thay đổi database.
SELECT
    p.id,
    p.title,
    p.status,
    p.deal_type,
    p.price_period,
    p.category_id,
    c.name AS category_name,
    p.customer_id,
    p.published_at,
    p.created_at
FROM dbo.properties AS p
LEFT JOIN dbo.categories AS c
    ON c.id = p.category_id
WHERE LOWER(LTRIM(RTRIM(COALESCE(p.status, '')))) LIKE 'publish%'
ORDER BY p.published_at DESC, p.created_at DESC, p.id DESC;
