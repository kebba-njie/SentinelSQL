USE SentinelSQL;
GO

-- Final Security Assessment Report

SELECT
    finding_code AS Finding_ID,
    finding_title AS Finding_Title,
    category AS Security_Category,
    UPPER(severity) AS Severity,
    description AS Finding_Description,
    affected_object AS Affected_Object,
    recommendation AS Recommended_Action
FROM dbo.SecurityFindings
ORDER BY
    CASE UPPER(severity)
        WHEN 'CRITICAL' THEN 1
        WHEN 'HIGH' THEN 2
        WHEN 'MEDIUM' THEN 3
        WHEN 'LOW' THEN 4
        ELSE 5
    END,
    finding_code;

-- Security Assessment Summary

SELECT
    COUNT(*) AS Total_Findings,

    SUM(CASE WHEN UPPER(severity) = 'CRITICAL'
        THEN 1 ELSE 0 END) AS Critical_Findings,

    SUM(CASE WHEN UPPER(severity) = 'HIGH'
        THEN 1 ELSE 0 END) AS High_Findings,

    SUM(CASE WHEN UPPER(severity) = 'MEDIUM'
        THEN 1 ELSE 0 END) AS Medium_Findings,

    SUM(CASE WHEN UPPER(severity) = 'LOW'
        THEN 1 ELSE 0 END) AS Low_Findings

FROM dbo.SecurityFindings;

GO