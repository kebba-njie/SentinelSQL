USE SentinelSQL;
GO

SELECT
    DP.name AS Database_Principal,
    DP.type_desc AS Principal_Type,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,
    P.class_desc AS Permission_Scope

FROM sys.database_permissions AS P

INNER JOIN sys.database_principals AS DP
    ON P.grantee_principal_id = DP.principal_id

WHERE P.permission_name IN
(
    'CONTROL',
    'ALTER',
    'TAKE OWNERSHIP',
    'IMPERSONATE',
    'CREATE TABLE',
    'CREATE VIEW',
    'CREATE PROCEDURE',
    'VIEW DEFINITION'
)

ORDER BY
    DP.name,
    P.permission_name;
GO