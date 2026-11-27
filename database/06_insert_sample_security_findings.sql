USE SentinelSQL;
GO

INSERT INTO dbo.SecurityFindings
(
    finding_code,
    finding_title,
    category,
    severity,
    description,
    affected_object,
    recommendation
)
VALUES
(
    'DB-001',
    'Excessive Database Permissions',
    'Access Control',
    'HIGH',
    'A database user has permissions beyond those required for their role.',
    'Database User: analyst_user',
    'Apply the principle of least privilege and remove unnecessary permissions.'
),
(
    'DB-002',
    'Sensitive Data Exposure',
    'Data Protection',
    'CRITICAL',
    'A table contains sensitive customer information without an appropriate protection assessment.',
    'dbo.CustomerRecords',
    'Review access restrictions and apply suitable data protection controls.'
),
(
    'DB-003',
    'Weak Password Policy',
    'Authentication',
    'MEDIUM',
    'The database environment may not enforce an adequate password policy.',
    'Database Authentication',
    'Review authentication settings and enforce a strong password policy.'
),
(
    'DB-004',
    'Missing Security Audit',
    'Auditing',
    'LOW',
    'Database security events are not being recorded through a defined audit process.',
    'Database Audit Configuration',
    'Configure auditing for important security-related database events.'
);
GO