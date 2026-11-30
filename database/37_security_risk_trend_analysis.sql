USE SentinelSQL;
GO

-- Analyze security findings across historical snapshots

SELECT
    snapshot_label,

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

    MAX(recorded_at) AS Snapshot_Recorded_At

FROM dbo.SecurityFindingsHistory

GROUP BY snapshot_label

ORDER BY MAX(recorded_at) ASC;
GO