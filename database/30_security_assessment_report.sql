USE SentinelSQL;
GO

;WITH LatestBackup AS
(
    SELECT TOP 1
        backup_finish_date,
        type
    FROM msdb.dbo.backupset
    WHERE database_name = DB_NAME()
      AND backup_finish_date IS NOT NULL
    ORDER BY backup_finish_date DESC
),
HighRiskPermissions AS
(
    SELECT COUNT(*) AS Permission_Count
    FROM sys.database_permissions
    WHERE permission_name IN
    (
        'CONTROL',
        'ALTER',
        'TAKE OWNERSHIP'
    )
),
FindingSummary AS
(
    SELECT
        COUNT(*) AS Total_Findings,
        SUM(CASE WHEN severity = 'CRITICAL' THEN 1 ELSE 0 END)
            AS Critical_Findings,
        SUM(CASE WHEN severity = 'HIGH' THEN 1 ELSE 0 END)
            AS High_Findings
    FROM dbo.SecurityFindings
)

SELECT
    'Database Encryption' AS Assessment_Category,
    CASE
        WHEN is_encrypted = 1 THEN 'ENCRYPTION ENABLED'
        ELSE 'REVIEW - NOT ENCRYPTED'
    END AS Assessment_Status,
    DB_NAME() AS Assessment_Detail
FROM sys.databases
WHERE name = DB_NAME()

UNION ALL

SELECT
    'Latest Database Backup',
    CASE
        WHEN B.backup_finish_date IS NULL
            THEN 'REVIEW - NO BACKUP RECORD'
        WHEN B.backup_finish_date < DATEADD(DAY, -7, SYSDATETIME())
            THEN 'REVIEW - BACKUP OLDER THAN 7 DAYS'
        ELSE 'RECENT BACKUP FOUND'
    END,
    COALESCE(
        CONVERT(VARCHAR(19), B.backup_finish_date, 120),
        'No backup record found'
    )
FROM LatestBackup AS B

UNION ALL

SELECT
    'High-Risk Database Permissions',
    CASE
        WHEN H.Permission_Count > 0
            THEN 'REVIEW REQUIRED'
        ELSE 'NO MATCHING PERMISSIONS FOUND'
    END,
    CAST(H.Permission_Count AS VARCHAR(20))
        + ' matching permission entries'
FROM HighRiskPermissions AS H

UNION ALL

SELECT
    'Security Findings',
    CASE
        WHEN F.Critical_Findings > 0
            THEN 'CRITICAL FINDINGS RECORDED'
        WHEN F.High_Findings > 0
            THEN 'HIGH FINDINGS RECORDED'
        ELSE 'REVIEW RECORDED FINDINGS'
    END,
    CAST(F.Total_Findings AS VARCHAR(20))
        + ' total; '
        + CAST(F.Critical_Findings AS VARCHAR(20))
        + ' critical; '
        + CAST(F.High_Findings AS VARCHAR(20))
        + ' high'
FROM FindingSummary AS F;

GO