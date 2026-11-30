USE SentinelSQL;
GO

SELECT
    DP.name AS Database_Role,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,
    P.class_desc AS Permission_Scope,

    CASE
        WHEN P.permission_name IN
        (
            'CONTROL',
            'ALTER',
            'TAKE OWNERSHIP',
            'IMPERSONATE'
        )
            THEN 'HIGH RISK - REVIEW'

        WHEN P.state_desc = 'GRANT'
            THEN 'GRANTED - REVIEW'

        WHEN P.state_desc = 'DENY'
            THEN 'DENIED - REVIEW'

        ELSE 'REVIEW'
    END AS Security_Assessment,

    CASE
        WHEN P.class_desc = 'OBJECT_OR_COLUMN'
            THEN OBJECT_NAME(P.major_id)

        WHEN P.class_desc = 'SCHEMA'
            THEN SCHEMA_NAME(P.major_id)

        ELSE 'DATABASE'
    END AS Affected_Object

FROM sys.database_permissions AS P

INNER JOIN sys.database_principals AS DP
    ON P.grantee_principal_id = DP.principal_id

WHERE DP.name = 'public'

ORDER BY
    P.permission_name,
    P.class_desc;
GO