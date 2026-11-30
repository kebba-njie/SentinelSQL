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

-- Display snapshots being compared
SELECT
    @PreviousSnapshot AS Previous_Snapshot,
    @LatestSnapshot AS Latest_Snapshot;

-- Detect findings no longer present
SELECT
    P.finding_code,
    P.finding_title,
    P.category,
    P.severity,
    P.recorded_at AS Previous_Recorded_At,
    'NOT PRESENT IN LATEST SNAPSHOT' AS Detection_Status

FROM dbo.SecurityFindingsHistory AS P

WHERE P.snapshot_label = @PreviousSnapshot

AND NOT EXISTS
(
    SELECT 1
    FROM dbo.SecurityFindingsHistory AS L
    WHERE L.snapshot_label = @LatestSnapshot
      AND L.finding_code = P.finding_code
)

ORDER BY
    CASE P.severity
        WHEN 'CRITICAL' THEN 1
        WHEN 'HIGH' THEN 2
        WHEN 'MEDIUM' THEN 3
        WHEN 'LOW' THEN 4
        ELSE 5
    END;
GO