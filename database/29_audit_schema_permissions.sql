USE SentinelSQL;
GO

SELECT
    DP.name AS Principal_Name,
    DP.type_desc AS Principal_Type,
    S.name AS Schema_Name,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,

    CASE
        WHEN P.permission_name IN
        (
            'CONTROL',
            'ALTER',
            'TAKE OWNERSHIP'
        )
            THEN 'HIGH RISK - REVIEW'

        WHEN P.permission_name IN
        (
            'INSERT',
            'UPDATE',
            'DELETE',
            'EXECUTE'
        )
            THEN 'ACCESS - REVIEW'

        ELSE 'REVIEW'
    END AS Security_Assessment

FROM sys.database_permissions AS P

INNER JOIN sys.database_principals AS DP
    ON P.grantee_principal_id = DP.principal_id

INNER JOIN sys.schemas AS S
    ON P.major_id = S.schema_id

WHERE P.class_desc = 'SCHEMA'

ORDER BY
    S.name,
    DP.name,
    P.permission_name;
GO