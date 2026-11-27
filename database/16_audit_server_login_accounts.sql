USE SentinelSQL;
GO

SELECT
    SP.name AS Login_Name,
    SP.type_desc AS Login_Type,
    SP.is_disabled AS Is_Disabled,
    SP.create_date AS Account_Created,
    SP.modify_date AS Last_Modified,
    SL.is_policy_checked AS Password_Policy_Enforced,
    SL.is_expiration_checked AS Password_Expiration_Enforced

FROM sys.server_principals AS SP

LEFT JOIN sys.sql_logins AS SL
    ON SP.principal_id = SL.principal_id

WHERE SP.type IN ('S', 'U', 'G')
AND SP.name NOT LIKE '##%'

ORDER BY SP.name;
GO