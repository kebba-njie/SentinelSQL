USE SentinelSQL;
GO

-- Executive Security Dashboard

WITH FindingSummary AS
(
    SELECT
        COUNT(*) AS Total_Findings,

        SUM(CASE
            WHEN UPPER(severity) = 'CRITICAL'
            THEN 1 ELSE 0
        END) AS Critical_Findings,

        SUM(CASE
            WHEN UPPER(severity) = 'HIGH'
            THEN 1 ELSE 0
        END) AS High_Findings,

        SUM(CASE
            WHEN UPPER(severity) = 'MEDIUM'
            THEN 1 ELSE 0
        END) AS Medium_Findings,

        SUM(CASE
            WHEN UPPER(severity) = 'LOW'
            THEN 1 ELSE 0
        END) AS Low_Findings

    FROM dbo.SecurityFindings
)

SELECT
    'DATABASE' AS Dashboard_Metric,
    DB_NAME() AS Metric_Value,
    'INFORMATION' AS Status

UNION ALL

SELECT
    'TOTAL SECURITY FINDINGS',
    CAST(Total_Findings AS VARCHAR(20)),
    'SUMMARY'
FROM FindingSummary

UNION ALL

SELECT
    'CRITICAL FINDINGS',
    CAST(Critical_Findings AS VARCHAR(20)),
    CASE
        WHEN Critical_Findings > 0 THEN 'REVIEW REQUIRED'
        ELSE 'NONE RECORDED'
    END
FROM FindingSummary

UNION ALL

SELECT
    'HIGH FINDINGS',
    CAST(High_Findings AS VARCHAR(20)),
    CASE
        WHEN High_Findings > 0 THEN 'REVIEW REQUIRED'
        ELSE 'NONE RECORDED'
    END
FROM FindingSummary

UNION ALL

SELECT
    'MEDIUM FINDINGS',
    CAST(Medium_Findings AS VARCHAR(20)),
    'SUMMARY'
FROM FindingSummary

UNION ALL

SELECT
    'LOW FINDINGS',
    CAST(Low_Findings AS VARCHAR(20)),
    'SUMMARY'
FROM FindingSummary;

GO