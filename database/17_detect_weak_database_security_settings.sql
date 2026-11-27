USE SentinelSQL;
GO

SELECT
    name AS Database_Name,

    is_trustworthy_on AS Trustworthy_Enabled,

    is_db_chaining_on AS Cross_Database_Chaining_Enabled,

    CASE
        WHEN is_trustworthy_on = 1
             AND is_db_chaining_on = 1
            THEN 'HIGH ATTENTION'

        WHEN is_trustworthy_on = 1
            THEN 'REVIEW TRUSTWORTHY SETTING'

        WHEN is_db_chaining_on = 1
            THEN 'REVIEW DATABASE CHAINING'

        ELSE 'NO FLAGGED SETTINGS'
    END AS Security_Assessment

FROM sys.databases

WHERE database_id > 4

ORDER BY name;
GO