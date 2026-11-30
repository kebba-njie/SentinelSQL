USE SentinelSQL;
GO

DECLARE @LatestSnapshot VARCHAR(100);
DECLARE @PreviousSnapshot VARCHAR(100);

-- Identify the latest snapshot
SELECT
    @LatestSnapshot = MAX(snapshot_label)
FROM dbo.SecurityFindingsHistory;

-- Identify the previous snapshot
SELECT
    @PreviousSnapshot = MAX(snapshot_label)
FROM dbo.SecurityFindingsHistory
WHERE snapshot_label <> @LatestSnapshot;

-- Display the snapshots being compared
SELECT
    @PreviousSnapshot AS Previous_Snapshot,
    @LatestSnapshot AS Latest_Snapshot;

-- Detect newly recorded findings
SELECT
    L.finding_code,
    L.finding_title,
    L.category,
    L.severity,
    L.recorded_at,
    'NEW FINDING' AS Detection_Status

FROM dbo.SecurityFindingsHistory AS L

WHERE L.snapshot_label = @LatestSnapshot

AND NOT EXISTS
(
    SELECT 1
    FROM dbo.SecurityFindingsHistory AS P
    WHERE P.snapshot_label = @PreviousSnapshot
      AND P.finding_code = L.finding_code
)

ORDER BY
    CASE L.severity
        WHEN 'CRITICAL' THEN 1
        WHEN 'HIGH' THEN 2
        WHEN 'MEDIUM' THEN 3
        WHEN 'LOW' THEN 4
        ELSE 5
    END;
GO