USE SentinelSQL;
GO

SELECT
    SP.name AS Login_Name,
    SP.type_desc AS Login_Type,
    P.permission_name AS Permission_Name,
    P.state_desc AS Permission_Status,
    P.class_desc AS Permission_Scope

FROM sys.server_permissions AS P

INNER JOIN sys.server_principals AS SP
    ON P.grantee_principal_id = SP.principal_id

WHERE P.permission_name IN
(
    'CONTROL SERVER',
    'ALTER ANY LOGIN',
    'ALTER ANY SERVER ROLE',
    'IMPERSONATE ANY LOGIN',
    'VIEW SERVER STATE',
    'ALTER SERVER STATE',
    'SHUTDOWN',
    'CREATE ANY DATABASE'
)

ORDER BY
    SP.name,
    P.permission_name;
GO