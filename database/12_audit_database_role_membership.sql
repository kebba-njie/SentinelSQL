USE SentinelSQL;
GO

SELECT
    Member.name AS Database_User,
    Member.type_desc AS User_Type,
    Role.name AS Database_Role

FROM sys.database_role_members AS DRM

INNER JOIN sys.database_principals AS Role
    ON DRM.role_principal_id = Role.principal_id

INNER JOIN sys.database_principals AS Member
    ON DRM.member_principal_id = Member.principal_id

WHERE Member.name NOT IN
(
    'dbo',
    'guest',
    'INFORMATION_SCHEMA',
    'sys'
)

ORDER BY
    Member.name,
    Role.name;
GO