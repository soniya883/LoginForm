# LoginForm

ASP.NET WebForms (.NET 4.6) login demo with SQL Server auth, SHA256 password hashing and account lockout.

## How to run
1. Create/restore DB using `LoginDB.sql` in SSMS.
2. Open this project in Visual Studio (target .NET 4.6).
3. Update `Web.config` connection string (NOT tracked) to point to your SQL Server.
4. Build and run. Default accounts: admin/admin, soniya/soniya123.
