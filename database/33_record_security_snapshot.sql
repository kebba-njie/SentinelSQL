USE SentinelSQL;
GO

DECLARE @SnapshotLabel VARCHAR(100);

SET @SnapshotLabel =
    'Snapshot ' + CONVERT(VARCHAR(19), SYSDATETIME(), 120);

-- Record the current security findings
INSERT INTO dbo.SecurityFindingsHistory
(
    source_finding_id,
    finding_code,
    finding_title,
    category,
    severity,
    description,
    snapshot_label
)
SELECT
    finding_id,
    finding_code,
    finding_title,
    category,
    severity,
    description,
    @SnapshotLabel
FROM dbo.SecurityFindings;

-- Display the newly recorded snapshot
SELECT
    snapshot_label,
    COUNT(*) AS Findings_Recorded,
    MIN(recorded_at) AS Recorded_At
FROM dbo.SecurityFindingsHistory
WHERE snapshot_label = @SnapshotLabel
GROUP BY snapshot_label;

GO