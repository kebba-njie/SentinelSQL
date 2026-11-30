USE SentinelSQL;
GO

SELECT
    A.name AS Audit_Name,
    A.is_state_enabled AS Is_Audit_Enabled,
    A.queue_delay AS Queue_Delay_Milliseconds,
    A.on_failure_desc AS On_Failure_Action,
    FA.log_file_path AS Audit_Log_Path,
    FA.max_file_size AS Maximum_File_Size_MB,
    FA.max_rollover_files AS Maximum_Rollover_Files

FROM sys.server_audits AS A

LEFT JOIN sys.server_file_audits AS FA
    ON A.audit_id = FA.audit_id

ORDER BY A.name;
GO