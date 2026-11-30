USE SentinelSQL;
GO

SELECT
    name AS Database_Name,
    is_encrypted AS Is_Encrypted,

    CASE
        WHEN is_encrypted = 1
            THEN 'ENCRYPTION ENABLED'

        WHEN is_encrypted = 0
            THEN 'REVIEW - NOT ENCRYPTED'

        ELSE 'UNKNOWN'
    END AS Encryption_Status,

    CASE
        WHEN is_encrypted = 1
            THEN 'Database encryption is enabled.'

        WHEN is_encrypted = 0
            THEN 'Review whether encryption is required for this database.'

        ELSE 'Encryption status could not be determined.'
    END AS Security_Recommendation

FROM sys.databases

WHERE database_id > 4

ORDER BY name;
GO