c# SentinelSQL

\### Database Security Auditing and Risk Assessment System



SentinelSQL is a SQL Server-based cybersecurity project focused on database security auditing, risk assessment, and security findings management.



Developed using Transact-SQL (T-SQL), the project contains a collection of SQL scripts designed to examine database permissions, user accounts, server roles, security configurations, backup settings, encryption, and other database security controls.



The system brings together individual security auditing queries, risk assessment techniques, historical findings analysis, and reporting capabilities to demonstrate practical database security concepts.



\---



\## 1. Project Objectives



The primary objectives of SentinelSQL are to:



\- Examine database and server-level access permissions.

\- Identify potentially excessive or risky privileges.

\- Review database users, server logins, and role memberships.

\- Assess selected SQL Server security configurations.

\- Examine backup and encryption-related settings.

\- Record and categorize security findings.

\- Calculate and review security risk scores.

\- Track changes in security findings over time.

\- Generate consolidated security assessment reports.



\---



\## 2. Features and Functionality



SentinelSQL contains 37 SQL scripts covering the following areas.



\### A. Login Monitoring and Security Findings



| Script | Feature | What It Does |

|---|---|---|

| 04 | Repeated Failed Login Detection | Examines login activity to identify accounts or IP addresses with repeated failed login attempts. |

| 05 | Security Findings Table | Creates the database table used to store security findings and their associated details. |

| 06 | Sample Security Findings | Inserts illustrative security findings for demonstration and testing. |

| 07 | Findings Verification | Retrieves stored findings to verify that the findings management structure contains the expected records. |

| 08 | Security Risk Scoring | Calculates numerical risk scores to help assess and prioritize recorded security findings. |

| 09 | Findings Summary | Summarizes security findings according to their severity and other relevant categories. |



\### B. Database Access and Permission Auditing



| Script | Feature | What It Does |

|---|---|---|

| 10 | Database Permission Audit | Examines permissions assigned within the database. |

| 11 | Database User Permission Audit | Reviews permissions associated with individual database users. |

| 12 | Database Role Membership Audit | Examines database role memberships to understand how access is assigned. |

| 13 | High-Risk Permission Assessment | Identifies potentially sensitive or excessive database permissions requiring further review. |

| 14 | Sensitive Database Object Audit | Examines selected database objects that may contain sensitive information or require additional protection. |

| 15 | Database Security Configuration Audit | Reviews selected database security configuration settings. |

| 16 | SQL Server Login Audit | Examines SQL Server login accounts and relevant account information. |

| 17 | Weak Security Settings Detection | Checks selected database security settings for potentially weak configurations. |

| 18 | Orphaned Database User Detection | Identifies database users that are not associated with a corresponding server login. |

| 19 | Database Ownership Audit | Reviews database ownership information to identify configurations requiring attention. |

| 20 | Security Findings Review | Displays recorded security findings for review and investigation. |



\### C. Server-Level Security Auditing



| Script | Feature | What It Does |

|---|---|---|

| 21 | Server-Level Permission Audit | Examines permissions assigned at the SQL Server instance level. |

| 22 | Server Role Membership Audit | Reviews membership in server-level roles. |

| 23 | Privileged Server Account Assessment | Examines privileged server accounts and highlights access configurations that may require additional scrutiny. |

| 24 | SQL Server Audit Configuration Review | Reviews selected SQL Server auditing configuration information. |

| 25 | Database Backup Security Audit | Examines available database backup information and related security considerations. |

| 26 | Database Encryption Assessment | Reviews database encryption-related information and metadata. |

| 27 | Stored Procedure Permission Audit | Examines permissions assigned to stored procedures. |

| 28 | Public Role Permission Audit | Reviews permissions granted to the public database role. |

| 29 | Schema Permission Audit | Examines permissions assigned at the database schema level. |

| 30 | Consolidated Security Assessment Report | Combines selected security assessment results into a consolidated report. |



\### D. Security Findings History and Trend Analysis



| Script | Feature | What It Does |

|---|---|---|

| 31 | Security Findings History | Creates the table used to maintain historical security findings. |

| 32 | Findings History Review | Retrieves and reviews previously recorded security findings. |

| 33 | Security Snapshot Recording | Records security assessment snapshots to support historical comparisons. |

| 34 | Security Snapshot Comparison | Compares recorded security snapshots to identify changes between assessments. |

| 35 | New Security Findings Detection | Identifies findings appearing in a newer snapshot that were absent from the previous snapshot. |

| 36 | Resolved Security Findings Detection | Identifies findings absent from the latest snapshot. Their absence does not independently confirm remediation. |

| 37 | Security Risk Trend Analysis | Examines historical risk information to help identify changes in security findings over time. |



\### E. Reporting and Security Assessment



| Script | Feature | What It Does |

|---|---|---|

| 38 | Database Security Compliance Review | Performs selected security control checks and presents review results. It is not a formal compliance certification. |

| 39 | Executive Security Dashboard | Presents a summarized view of security findings to support high-level assessment and review. |

| 40 | Final Security Assessment Report | Produces a consolidated final report containing security findings and assessment information. |



\---



\## 3. Technology Stack



| Technology | Purpose |

|---|---|

| Microsoft SQL Server | Database engine used for security assessment. |

| SQL Server Management Studio (SSMS) | Environment used to create and execute SQL scripts. |

| Transact-SQL (T-SQL) | Language used to implement auditing and assessment queries. |

| Git | Version control and project history management. |

| GitHub | Source code hosting and project documentation. |

| Windows PowerShell | Command-line environment used for project and Git operations. |



\---



\## 4. Repository Structure



```text

SentinelSQL/

│

├── database/

│   └── SQL security auditing and assessment scripts

│

├── documentation/

│   └── technical\_overview.md

│

├── screenshots/

│   └── Project screenshots

│

├── .gitignore

└── README.md

```



\---



\## 5. Installation and Setup



\### Prerequisites



\- Microsoft SQL Server

\- SQL Server Management Studio (SSMS)



\### Getting Started



1\. Clone or download the SentinelSQL repository.

2\. Open SQL Server Management Studio.

3\. Connect to your SQL Server instance.

4\. Create or select a database named `SentinelSQL`.

5\. Open the required SQL scripts from the `database` directory.

6\. Review the script contents and dependencies.

7\. Execute the scripts in the appropriate order.



\*\*Important:\*\* Some scripts depend on tables or other database objects created by earlier scripts. Use a test database and review each script before execution.



\---



\## 6. Security Findings Classification



SentinelSQL organizes security findings using four severity levels:



\- \*\*CRITICAL\*\* — Findings requiring the highest level of attention.

\- \*\*HIGH\*\* — Significant security concerns requiring investigation.

\- \*\*MEDIUM\*\* — Security concerns that should be reviewed and addressed.

\- \*\*LOW\*\* — Lower-priority observations for security improvement.



Findings include information such as descriptions, affected database objects, and recommendations to support further investigation.



\---



\## 7. Version Control and Development



Git and GitHub are used to manage the development of SentinelSQL.



The project is organized into individual commits to maintain a record of development activities, feature additions, and improvements.



This approach demonstrates incremental development and provides a history of how the project evolved.



\---



\## 8. Project Scope and Limitations



SentinelSQL is an educational cybersecurity project developed to demonstrate practical database security auditing and risk assessment using Microsoft SQL Server.



The following limitations apply:



\- Audit results depend on the SQL Server environment and the permissions available to the executing account.

\- Some checks rely on metadata exposed by SQL Server.

\- Sample security findings are illustrative and should not be interpreted as confirmed vulnerabilities in a production environment.

\- The absence of a finding in a later snapshot does not independently prove that an underlying security issue has been fixed.

\- The project does not replace a professional security audit, penetration test, or formal compliance certification.



\---



\## 9. Future Development



Potential areas for further development include:



\- Expanding database security audit coverage.

\- Improving automated security assessment.

\- Enhancing historical risk analysis.

\- Introducing additional validation and testing.

\- Improving security reporting and visualization.

\- Expanding technical documentation.



\---



\## 10. Author



\*\*Kebba Njie\*\*



SentinelSQL was developed as a practical cybersecurity and database security learning project.



\---

