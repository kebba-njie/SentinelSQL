USE SentinelSQL;
GO

SELECT
    SCHEMA_NAME(T.schema_id) AS Schema_Name,
    T.name AS Table_Name,
    C.name AS Potential_Sensitive_Column,
    TYPE_NAME(C.user_type_id) AS Data_Type

FROM sys.tables AS T

INNER JOIN sys.columns AS C
    ON T.object_id = C.object_id

WHERE
    C.name LIKE '%password%'
    OR C.name LIKE '%email%'
    OR C.name LIKE '%phone%'
    OR C.name LIKE '%address%'
    OR C.name LIKE '%credit%'
    OR C.name LIKE '%account%'
    OR C.name LIKE '%salary%'
    OR C.name LIKE '%ssn%'
    OR C.name LIKE '%national_id%'

ORDER BY
    Schema_Name,
    Table_Name,
    C.name;
GO