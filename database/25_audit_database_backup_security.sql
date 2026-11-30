USE SentinelSQL;
GO

WITH LatestBackups AS
(
    SELECT
        database_name,
        type AS Backup_Type,
        backup_start_date,
        backup_finish_date,
        backup_size,

        ROW_NUMBER() OVER
        (
            PARTITION BY database_name
            ORDER BY backup_finish_date DESC
        ) AS Backup_Rank

    FROM msdb.dbo.backupset
)

SELECT
    D.name AS Database_Name,

    CASE
        WHEN B.database_name IS NULL
            THEN 'NO BACKUP FOUND'

        WHEN B.Backup_Type = 'D'
            THEN 'FULL'

        WHEN B.Backup_Type = 'I'
            THEN 'DIFFERENTIAL'

        WHEN B.Backup_Type = 'L'
            THEN 'TRANSACTION LOG'

        ELSE 'OTHER'
    END AS Latest_Backup_Type,

    B.backup_start_date AS Backup_Start_Date,
    B.backup_finish_date AS Backup_Finish_Date,

    CAST(B.backup_size / 1048576.0 AS DECIMAL(12,2))
        AS Backup_Size_MB,

    CASE
        WHEN B.database_name IS NULL
            THEN 'REVIEW - NO BACKUP RECORD'

        WHEN B.backup_finish_date < DATEADD(DAY, -7, GETDATE())
            THEN 'REVIEW - BACKUP OLDER THAN 7 DAYS'

        ELSE 'RECENT BACKUP FOUND'
    END AS Backup_Review_Status

FROM sys.databases AS D

LEFT JOIN LatestBackups AS B
    ON D.name = B.database_name
    AND B.Backup_Rank = 1

WHERE D.database_id > 4

ORDER BY D.name;
GO