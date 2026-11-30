USE SentinelSQL;
GO

-- Create the security findings history table
IF OBJECT_ID('dbo.SecurityFindingsHistory', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.SecurityFindingsHistory
    (
        history_id INT IDENTITY(1,1) PRIMARY KEY,
        source_finding_id INT,
        finding_code VARCHAR(50),
        finding_title VARCHAR(200),
        category VARCHAR(100),
        severity VARCHAR(20),
        description VARCHAR(MAX),
        snapshot_label VARCHAR(100),
        recorded_at DATETIME2 DEFAULT SYSDATETIME()
    );
END;
GO

-- Record the initial security findings snapshot
IF NOT EXISTS
(
    SELECT 1
    FROM dbo.SecurityFindingsHistory
)
BEGIN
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
        'Initial Baseline'
    FROM dbo.SecurityFindings;
END;
GO

-- Review the recorded history
SELECT
    history_id,
    finding_code,
    finding_title,
    category,
    severity,
    snapshot_label,
    recorded_at
FROM dbo.SecurityFindingsHistory
ORDER BY recorded_at DESC, finding_code;
GO