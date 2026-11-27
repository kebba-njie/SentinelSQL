USE SentinelSQL;
GO

SELECT
    DP.name AS Database_User,
    DP.type_desc AS User_Type,
    DP.authentication_type_desc AS Authentication_Type,
    DP.create_date AS Account_Created

FROM sys.database_principals AS DP

WHERE DP.type IN ('S', 'U', 'G')

AND DP.authentication_type_desc = 'INSTANCE'

AND DP.name NOT IN
(
    'dbo',
    'guest',
    'INFORMATION_SCHEMA',
    'sys'
)

AND NOT EXISTS
(
    SELECT 1
    FROM sys.server_principals AS SP
    WHERE SP.sid = DP.sid
)

ORDER BY DP.name;
GO