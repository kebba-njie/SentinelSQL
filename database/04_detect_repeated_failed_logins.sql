USE SentinelSQL;
GO

SELECT
    username,
    ip_address,
    COUNT(*) AS failed_attempts
FROM dbo.LoginActivity
WHERE login_status = 'FAILED'
GROUP BY username, ip_address
HAVING COUNT(*) >= 3;
GO