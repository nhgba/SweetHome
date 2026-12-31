USE SweetHome;
GO

-- 1. Kiem tra bang
SELECT
    OBJECT_ID(N'dbo.property_viewing_appointments', N'U')
        AS TableExists;

-- 2. Kiem tra cac khoa ngoai
SELECT
    name AS ForeignKeyName,
    OBJECT_NAME(parent_object_id) AS TableName
FROM sys.foreign_keys
WHERE parent_object_id =
    OBJECT_ID(N'dbo.property_viewing_appointments');

-- 3. Kiem tra cac cot
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'property_viewing_appointments'
ORDER BY ORDINAL_POSITION;
GO