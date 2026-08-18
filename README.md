# Online Complaint Management System

Java Full Stack college project using JSP, Servlets, JDBC, MySQL, Bootstrap 5, and Apache Tomcat 9.

## Setup

For full line-by-line setup, admin usage, database management, and local Wi-Fi sharing instructions, read:

```text
SETUP.md
```

1. Create the database:
   ```sql
   SOURCE database.sql;
   ```
2. Configure database credentials if needed:
   - Environment variables: `CMS_DB_URL`, `CMS_DB_USER`, `CMS_DB_PASSWORD`
   - Or JVM properties: `-Dcms.db.url=... -Dcms.db.user=... -Dcms.db.password=...`
3. Build the WAR:
   ```bash
   mvn clean package
   ```
4. Deploy `target/ComplaintManagementSystem.war` to Tomcat 9.

## Default Logins

- Admin: `admin` / `admin123`
- Staff: `electricity@cms.local` / `staff123`
- Staff: `internet@cms.local` / `staff123`
- Staff: `hostel@cms.local` / `staff123`

Default accounts and departments are created automatically after `database.sql` has created the tables.
