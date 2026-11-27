USE SentinelSQL;
GO

SELECT
    COUNT(*) AS Total_Findings,

    SUM(CASE
        WHEN severity = 'CRITICAL' THEN 10
        WHEN severity = 'HIGH' THEN 7
        WHEN severity = 'MEDIUM' THEN 4
        WHEN severity = 'LOW' THEN 1
        ELSE 0
    END) AS Total_Risk_Score,

    CASE
        WHEN SUM(CASE
            WHEN severity = 'CRITICAL' THEN 10
            WHEN severity = 'HIGH' THEN 7
            WHEN severity = 'MEDIUM' THEN 4
            WHEN severity = 'LOW' THEN 1
            ELSE 0
        END) >= 25 THEN 'CRITICAL RISK'

        WHEN SUM(CASE
            WHEN severity = 'CRITICAL' THEN 10
            WHEN severity = 'HIGH' THEN 7
            WHEN severity = 'MEDIUM' THEN 4
            WHEN severity = 'LOW' THEN 1
            ELSE 0
        END) >= 15 THEN 'HIGH RISK'

        WHEN SUM(CASE
            WHEN severity = 'CRITICAL' THEN 10
            WHEN severity = 'HIGH' THEN 7
            WHEN severity = 'MEDIUM' THEN 4
            WHEN severity = 'LOW' THEN 1
            ELSE 0
        END) >= 8 THEN 'MEDIUM RISK'

        ELSE 'LOW RISK'
    END AS Overall_Risk_Level

FROM dbo.SecurityFindings
WHERE finding_status <> 'RESOLVED';
GO