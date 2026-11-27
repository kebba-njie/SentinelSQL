USE SentinelSQL;
GO

SELECT
    DP.name AS Database_User,
    DP.type_desc AS User_Type,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,
    OBJECT_NAME(P.major_id) AS Affected_Object

FROM sys.database_permissions AS P

INNER JOIN sys.database_principals AS DP
    ON P.grantee_principal_id = DP.principal_id

WHERE DP.name NOT IN
(
    'dbo',
    'guest',
    'INFORMATION_SCHEMA',
    'sys'
)

ORDER BY
    DP.name,
    P.permission_name;
GO