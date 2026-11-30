USE SentinelSQL;
GO

-- 1. Display the security findings history
SELECT
    history_id,
    source_finding_id,
    finding_code,
    finding_title,
    category,
    severity,
    snapshot_label,
    recorded_at
FROM dbo.SecurityFindingsHistory
ORDER BY recorded_at DESC, finding_code;
GO

-- 2. Summarize historical findings by severity
SELECT
    severity,
    COUNT(*) AS Total_Findings
FROM dbo.SecurityFindingsHistory
GROUP BY severity
ORDER BY
    CASE severity
        WHEN 'CRITICAL' THEN 1
        WHEN 'HIGH' THEN 2
        WHEN 'MEDIUM' THEN 3
        WHEN 'LOW' THEN 4
        ELSE 5
    END;
GO

-- 3. Show the number of recorded snapshots
SELECT
    snapshot_label,
    COUNT(*) AS Findings_Recorded,
    MIN(recorded_at) AS First_Recorded,
    MAX(recorded_at) AS Last_Recorded
FROM dbo.SecurityFindingsHistory
GROUP BY snapshot_label
ORDER BY MAX(recorded_at) DESC;
GO