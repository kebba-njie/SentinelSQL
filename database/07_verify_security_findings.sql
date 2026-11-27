USE SentinelSQL;
GO

SELECT
    finding_code,
    finding_title,
    severity,
    finding_status
FROM dbo.SecurityFindings;
GO