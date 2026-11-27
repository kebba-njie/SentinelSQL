USE SentinelSQL;
GO

SELECT
    name AS Database_Name,
    user_access_desc AS User_Access_Mode,
    state_desc AS Database_State,
    is_read_only AS Is_Read_Only,
    is_encrypted AS Is_Encrypted,
    is_trustworthy_on AS Trustworthy_On,
    is_db_chaining_on AS Database_Chaining_On,
    recovery_model_desc AS Recovery_Model

FROM sys.databases

WHERE name = DB_NAME();
GO