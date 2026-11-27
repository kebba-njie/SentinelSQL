USE SentinelSQL;
GO

SELECT
    COUNT(*) AS Total_Findings,

    SUM(CASE
        WHEN severity = 'CRITICAL' THEN 1
        ELSE 0
    END) AS Critical_Findings,

    SUM(CASE
        WHEN severity = 'HIGH' THEN 1
        ELSE 0
    END) AS High_Findings,

    SUM(CASE
        WHEN severity = 'MEDIUM' THEN 1
        ELSE 0
    END) AS Medium_Findings,

    SUM(CASE
        WHEN severity = 'LOW' THEN 1
        ELSE 0
    END) AS Low_Findings,

    SUM(CASE
        WHEN finding_status <> 'RESOLVED' THEN 1
        ELSE 0
    END) AS Unresolved_Findings

FROM dbo.SecurityFindings;
GO