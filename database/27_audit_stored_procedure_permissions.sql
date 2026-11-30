USE SentinelSQL;
GO

SELECT
    DP.name AS Database_User,
    O.name AS Stored_Procedure_Name,
    SCHEMA_NAME(O.schema_id) AS Schema_Name,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,

    CASE
        WHEN P.permission_name IN ('CONTROL', 'ALTER', 'TAKE OWNERSHIP')
            THEN 'HIGH RISK - REVIEW'

        WHEN P.permission_name = 'EXECUTE'
            THEN 'EXECUTION ACCESS - REVIEW'

        ELSE 'REVIEW'
    END AS Security_Assessment

FROM sys.database_permissions AS P

INNER JOIN sys.database_principals AS DP
    ON P.grantee_principal_id = DP.principal_id

INNER JOIN sys.objects AS O
    ON P.major_id = O.object_id

WHERE
    O.type IN ('P', 'PC')
    AND P.class_desc = 'OBJECT_OR_COLUMN'
    AND P.permission_name IN
    (
        'CONTROL',
        'ALTER',
        'TAKE OWNERSHIP',
        'EXECUTE'
    )
    AND DP.name NOT IN
    (
        'dbo',
        'guest',
        'INFORMATION_SCHEMA',
        'sys'
    )

ORDER BY
    DP.name,
    O.name,
    P.permission_name;
GO