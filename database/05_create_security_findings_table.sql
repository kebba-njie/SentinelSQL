USE SentinelSQL;
GO

CREATE TABLE dbo.SecurityFindings
(
    finding_id INT IDENTITY(1,1) PRIMARY KEY,
    finding_code VARCHAR(20) NOT NULL UNIQUE,
    finding_title VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    description VARCHAR(500) NOT NULL,
    affected_object VARCHAR(150),
    recommendation VARCHAR(500) NOT NULL,
    finding_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    detected_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT CK_SecurityFindings_Severity
        CHECK (severity IN ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW')),

    CONSTRAINT CK_SecurityFindings_Status
        CHECK (finding_status IN ('OPEN', 'IN_PROGRESS', 'RESOLVED'))
);
GO