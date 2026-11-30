USE SentinelSQL;
GO

-- Compare security findings across historical snapshots

DECLARE @OlderSnapshot VARCHAR(100);
DECLARE @NewerSnapshot VARCHAR(100);

-- Select the two most recent snapshots
SELECT
    @NewerSnapshot = MAX(snapshot_label)
FROM dbo.SecurityFindingsHistory;

SELECT
    @OlderSnapshot = MAX(snapshot_label)
FROM dbo.SecurityFindingsHistory
WHERE snapshot_label <> @NewerSnapshot;

-- Display the snapshots being compared
SELECT
    @OlderSnapshot AS Older_Snapshot,
    @NewerSnapshot AS Newer_Snapshot;

-- Compare the findings
SELECT
    COALESCE(O.finding_code, N.finding_code) AS Finding_Code,

    O.finding_title AS Older_Title,
    N.finding_title AS Newer_Title,

    O.severity AS Older_Severity,
    N.severity AS Newer_Severity,

    CASE
        WHEN O.finding_code IS NULL
            THEN 'NEW FINDING'

        WHEN N.finding_code IS NULL
            THEN 'FINDING NOT PRESENT IN NEWER SNAPSHOT'

        WHEN O.severity <> N.severity
            THEN 'SEVERITY CHANGED'

        ELSE 'NO CHANGE'
    END AS Comparison_Result

FROM
(
    SELECT *
    FROM dbo.SecurityFindingsHistory
    WHERE snapshot_label = @OlderSnapshot
) AS O

FULL OUTER JOIN
(
    SELECT *
    FROM dbo.SecurityFindingsHistory
    WHERE snapshot_label = @NewerSnapshot
) AS N

ON O.finding_code = N.finding_code

ORDER BY Finding_Code;
GO