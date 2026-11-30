USE SentinelSQL;
GO

SELECT
    LoginAccount.name AS Login_Name,
    ServerRole.name AS Server_Role,
    LoginAccount.type_desc AS Login_Type,
    LoginAccount.is_disabled AS Is_Disabled

FROM sys.server_role_members AS RoleMembers

INNER JOIN sys.server_principals AS ServerRole
    ON RoleMembers.role_principal_id = ServerRole.principal_id

INNER JOIN sys.server_principals AS LoginAccount
    ON RoleMembers.member_principal_id = LoginAccount.principal_id

ORDER BY
    ServerRole.name,
    LoginAccount.name;
GO