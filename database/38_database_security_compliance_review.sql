USE SentinelSQL;
GO

-- Database Security Compliance Review

SELECT
    'C-001' AS Control_ID,
    'Database Encryption' AS Security_Control,
    CASE
        WHEN is_encrypted = 1 THEN 'PASS'
        ELSE 'REVIEW REQUIRED'
    END AS Assessment_Result,
    'Encryption at rest should be evaluated.'
        AS Recommendation
FROM sys.databases
WHERE name = DB_NAME()

UNION ALL

SELECT
    'C-002',
    'Database Backup',
    CASE
        WHEN MAX(backup_finish_date) IS NULL
            THEN 'REVIEW REQUIRED'
        WHEN MAX(backup_finish_date) <
             DATEADD(DAY, -7, SYSDATETIME())
            THEN 'REVIEW REQUIRED'
        ELSE 'PASS'
    END,
    'Review backup recency and recovery requirements.'
FROM msdb.dbo.backupset
WHERE database_name = DB_NAME()

UNION ALL

SELECT
    'C-003',
    'Excessive Database Permissions',
    CASE
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'REVIEW REQUIRED'
    END,
    'Review CONTROL, ALTER and TAKE OWNERSHIP permissions.'
FROM sys.database_permissions
WHERE permission_name IN
(
    'CONTROL',
    'ALTER',
    'TAKE OWNERSHIP'
)

UNION ALL

SELECT
    'C-004',
    'Security Findings Management',
    CASE
        WHEN COUNT(*) = 0 THEN 'REVIEW REQUIRED'
        ELSE 'PASS'
    END,
    'Maintain and review documented security findings.'
FROM dbo.SecurityFindings;

GO