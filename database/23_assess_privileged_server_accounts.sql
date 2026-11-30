USE SentinelSQL;
GO

SELECT
    LoginAccount.name AS Login_Name,
    LoginAccount.type_desc AS Login_Type,
    LoginAccount.is_disabled AS Is_Disabled,

    ServerRole.name AS Server_Role,

    Permission.permission_name AS Explicit_Permission,

    CASE
        WHEN ServerRole.name = 'sysadmin'
            THEN 'CRITICAL'

        WHEN Permission.permission_name = 'CONTROL SERVER'
            THEN 'CRITICAL'

        WHEN ServerRole.name IN ('securityadmin', 'serveradmin')
            THEN 'HIGH'

        WHEN Permission.permission_name IN
        (
            'ALTER ANY LOGIN',
            'ALTER ANY SERVER ROLE',
            'IMPERSONATE ANY LOGIN'
        )
            THEN 'HIGH'

        ELSE 'REVIEW'
    END AS Risk_Level

FROM sys.server_principals AS LoginAccount

LEFT JOIN sys.server_role_members AS RoleMembers
    ON LoginAccount.principal_id = RoleMembers.member_principal_id

LEFT JOIN sys.server_principals AS ServerRole
    ON RoleMembers.role_principal_id = ServerRole.principal_id

LEFT JOIN sys.server_permissions AS Permission
    ON LoginAccount.principal_id = Permission.grantee_principal_id

WHERE
    ServerRole.name IN
    (
        'sysadmin',
        'securityadmin',
        'serveradmin'
    )

    OR Permission.permission_name IN
    (
        'CONTROL SERVER',
        'ALTER ANY LOGIN',
        'ALTER ANY SERVER ROLE',
        'IMPERSONATE ANY LOGIN'
    )

ORDER BY
    Risk_Level,
    LoginAccount.name;
GO