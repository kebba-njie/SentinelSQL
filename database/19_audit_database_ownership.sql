USE SentinelSQL;
GO

SELECT
    D.name AS Database_Name,
    SP.name AS Database_Owner,
    SP.type_desc AS Owner_Login_Type,
    SP.is_disabled AS Owner_Login_Disabled,

    CASE
        WHEN SP.name IS NULL
            THEN 'OWNER LOGIN NOT FOUND'

        WHEN SP.is_disabled = 1
            THEN 'DISABLED OWNER LOGIN'

        ELSE 'REVIEW DATABASE OWNERSHIP'
    END AS Security_Assessment

FROM sys.databases AS D

LEFT JOIN sys.server_principals AS SP
    ON D.owner_sid = SP.sid

WHERE D.database_id > 4

ORDER BY D.name;
GO