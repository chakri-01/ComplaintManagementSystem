# Complaint Management System Setup And User Manual

This guide explains how to download, configure, run, manage, and share the Online Complaint Management System after cloning it from GitHub.

## 1. Required Software

Install these before running the project:

1. Java JDK 8 or higher
2. Apache Maven
3. MySQL Server
4. Apache Tomcat 9
5. VS Code, Eclipse EE, or IntelliJ IDEA
6. Git

Recommended versions:

- JDK: 8, 11, 17, or newer
- Tomcat: 9.x
- MySQL: 8.x
- Maven: 3.x

## 2. Download Project From GitHub

Open Command Prompt, PowerShell, or VS Code terminal.

Go to the folder where you want to store the project:

```bash
cd D:\
```

Clone the project:

```bash
git clone https://github.com/YOUR_USERNAME/ComplaintManagementSystem.git
```

Go inside the project:

```bash
cd ComplaintManagementSystem
```

Open in VS Code:

```bash
code .
```

If you downloaded ZIP from GitHub:

1. Click **Code** on GitHub.
2. Click **Download ZIP**.
3. Extract the ZIP.
4. Open the extracted `ComplaintManagementSystem` folder in VS Code.

## 3. Set Java Path On Windows

Check Java:

```bash
java -version
javac -version
```

If Java is not recognized:

1. Install JDK.
2. Copy the JDK path, for example:

```text
C:\Program Files\Java\jdk-17
```

3. Open **Start Menu**.
4. Search **Environment Variables**.
5. Open **Edit the system environment variables**.
6. Click **Environment Variables**.
7. Under **System variables**, click **New**.
8. Variable name:

```text
JAVA_HOME
```

9. Variable value:

```text
C:\Program Files\Java\jdk-17
```

10. Select the `Path` variable.
11. Click **Edit**.
12. Click **New**.
13. Add:

```text
%JAVA_HOME%\bin
```

14. Click **OK** on all windows.
15. Restart VS Code or terminal.

Check again:

```bash
java -version
javac -version
```

## 4. Set Maven Path On Windows

Check Maven:

```bash
mvn -version
```

If Maven is not recognized:

1. Download Maven from:

```text
https://maven.apache.org/download.cgi
```

2. Extract Maven, for example:

```text
C:\apache-maven-3.9.9
```

3. Open **Environment Variables**.
4. Under **System variables**, click **New**.
5. Variable name:

```text
MAVEN_HOME
```

6. Variable value:

```text
C:\apache-maven-3.9.9
```

7. Edit `Path`.
8. Add:

```text
%MAVEN_HOME%\bin
```

9. Restart VS Code or terminal.

Check:

```bash
mvn -version
```

## 5. Set Tomcat Path

Download Tomcat 9 from:

```text
https://tomcat.apache.org/download-90.cgi
```

Extract it, for example:

```text
C:\apache-tomcat-9.0.XX
```

Optional environment variable:

1. Open **Environment Variables**.
2. Add new system variable:

```text
CATALINA_HOME
```

3. Value:

```text
C:\apache-tomcat-9.0.XX
```

4. Add this to `Path`:

```text
%CATALINA_HOME%\bin
```

Start Tomcat manually:

```bash
cd C:\apache-tomcat-9.0.XX\bin
startup.bat
```

Stop Tomcat:

```bash
shutdown.bat
```

Tomcat default URL:

```text
http://localhost:8080
```

## 6. Create MySQL Database

Open MySQL Command Line Client, MySQL Workbench, or terminal.

Login:

```bash
mysql -u root -p
```

Run the database file from inside the project folder:

```sql
SOURCE D:/ComplaintManagementSystem/database.sql;
```

If your project is in another folder, use that full path.

Example:

```sql
SOURCE D:/compliant system mangment/ComplaintManagementSystem/database.sql;
```

Check database:

```sql
SHOW DATABASES;
USE complaint_db;
SHOW TABLES;
```

Expected tables:

```text
admin
complaints
departments
feedback
staff
users
```

## 7. Configure Database Username And Password

Open:

```text
src/main/java/com/cms/dao/DBConnection.java
```

Default values:

```java
private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/complaint_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DEFAULT_USER = "root";
private static final String DEFAULT_PASSWORD = "";
```

If your MySQL root password is `admin123`, change:

```java
private static final String DEFAULT_PASSWORD = "admin123";
```

Better option: use environment variables instead of editing code.

Windows PowerShell:

```powershell
$env:CMS_DB_URL="jdbc:mysql://localhost:3306/complaint_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"
$env:CMS_DB_USER="root"
$env:CMS_DB_PASSWORD="your_mysql_password"
```

Then run Tomcat from the same terminal.

## 8. Build The Project

Inside the project folder:

```bash
mvn clean package
```

After successful build, WAR file is created here:

```text
target/ComplaintManagementSystem.war
```

## 9. Deploy On Tomcat

Copy this file:

```text
target/ComplaintManagementSystem.war
```

Paste it into Tomcat `webapps` folder:

```text
C:\apache-tomcat-9.0.XX\webapps
```

Start Tomcat:

```bash
cd C:\apache-tomcat-9.0.XX\bin
startup.bat
```

Open browser:

```text
http://localhost:8080/ComplaintManagementSystem
```

## 10. Default Login Details

Admin:

```text
Username: admin
Password: admin123
```

Staff:

```text
Email: electricity@cms.local
Password: staff123
```

```text
Email: internet@cms.local
Password: staff123
```

```text
Email: hostel@cms.local
Password: staff123
```

Student users can register from the registration page.

## 11. User Manual

### Student/User

1. Open:

```text
http://localhost:8080/ComplaintManagementSystem
```

2. Click **Register as Student**.
3. Fill name, email, phone, department, year, and password.
4. Login as **Student/User**.
5. Open **Raise Complaint**.
6. Select category, department, priority, and enter description.
7. Upload image if required.
8. Submit complaint.
9. Open **My Complaints** to track status.
10. After complaint is resolved, open **Feedback** and submit rating/comments.

### Admin

1. Login as admin.
2. Open **Dashboard** to see total complaints, users, departments, staff, pending, resolved, and closed counts.
3. Open **Users** to view or delete users.
4. Open **Departments** to add departments.
5. Open **Complaints** to view all complaints.
6. Assign a complaint to a department and staff member.
7. Change complaint status if required.
8. Open **Reports** to view status-wise and department-wise charts.

### Staff

1. Login as staff.
2. Open **Assigned Complaints**.
3. View complaints assigned by admin.
4. Change status to:

```text
In Progress
Resolved
Closed
```

5. Add resolution/progress note.
6. Submit update.

## 12. Complaint Status Flow

Normal flow:

```text
Pending -> Assigned -> In Progress -> Resolved -> Closed
```

Meaning:

- `Pending`: Student submitted complaint.
- `Assigned`: Admin assigned complaint to staff.
- `In Progress`: Staff started work.
- `Resolved`: Staff added resolution.
- `Closed`: Complaint completed.

## 13. Manage Admin And Staff From Database

Passwords are stored as hashed values. Do not type plain passwords directly into the database for admin/staff unless you also update the code to hash them.

The app automatically creates default admin and staff accounts when tables exist and are empty.

View admins:

```sql
USE complaint_db;
SELECT id, username FROM admin;
```

View staff:

```sql
SELECT s.id, s.name, s.email, d.department_name
FROM staff s
LEFT JOIN departments d ON s.department_id = d.id;
```

View users:

```sql
SELECT id, name, email, phone, department, year, created_at
FROM users;
```

View complaints:

```sql
SELECT c.complaint_id, u.name AS student, c.title, c.category, c.priority,
       c.status, d.department_name, s.name AS staff, c.created_date
FROM complaints c
JOIN users u ON c.user_id = u.id
LEFT JOIN departments d ON c.department_id = d.id
LEFT JOIN staff s ON c.assigned_staff = s.id
ORDER BY c.created_date DESC;
```

View feedback:

```sql
SELECT f.feedback_id, u.name, c.title, f.rating, f.comments, f.created_at
FROM feedback f
JOIN users u ON f.user_id = u.id
JOIN complaints c ON f.complaint_id = c.complaint_id;
```

Delete test data carefully:

```sql
DELETE FROM feedback;
DELETE FROM complaints;
DELETE FROM users;
```

Reset auto-increment after clearing test data:

```sql
ALTER TABLE feedback AUTO_INCREMENT = 1;
ALTER TABLE complaints AUTO_INCREMENT = 1;
ALTER TABLE users AUTO_INCREMENT = 1;
```

## 14. Efficient Database Access Tips

Use MySQL Workbench for easier viewing:

1. Open MySQL Workbench.
2. Connect to local MySQL.
3. Select `complaint_db`.
4. Right-click tables and choose **Select Rows**.
5. Use SQL editor for custom queries.

Useful queries:

Total complaints by status:

```sql
SELECT status, COUNT(*) AS total
FROM complaints
GROUP BY status;
```

Complaints by department:

```sql
SELECT d.department_name, COUNT(*) AS total
FROM complaints c
LEFT JOIN departments d ON c.department_id = d.id
GROUP BY d.department_name;
```

Pending complaints:

```sql
SELECT complaint_id, title, category, priority, created_date
FROM complaints
WHERE status = 'Pending'
ORDER BY created_date DESC;
```

Assigned complaints for one staff member:

```sql
SELECT complaint_id, title, status, resolution
FROM complaints
WHERE assigned_staff = 1;
```

## 15. Share Website Through Local Wi-Fi

Use this when your laptop and another phone/laptop are connected to the same Wi-Fi.

### Step 1: Find Your Laptop IP Address

Open Command Prompt:

```bash
ipconfig
```

Find the Wi-Fi adapter section.

Look for:

```text
IPv4 Address
```

Example:

```text
192.168.1.25
```

### Step 2: Start Tomcat

Start Tomcat on your laptop:

```bash
cd C:\apache-tomcat-9.0.XX\bin
startup.bat
```

Check locally:

```text
http://localhost:8080/ComplaintManagementSystem
```

### Step 3: Open From Another Device

On another phone/laptop connected to the same Wi-Fi, open:

```text
http://YOUR_LAPTOP_IP:8080/ComplaintManagementSystem
```

Example:

```text
http://192.168.1.25:8080/ComplaintManagementSystem
```

### Step 4: Allow Tomcat In Windows Firewall

If another device cannot open the site:

1. Open **Windows Defender Firewall**.
2. Click **Allow an app through firewall**.
3. Allow **Java(TM) Platform SE binary** on Private networks.
4. Or create an inbound rule for port `8080`.

Create inbound rule:

1. Open **Windows Defender Firewall with Advanced Security**.
2. Click **Inbound Rules**.
3. Click **New Rule**.
4. Select **Port**.
5. Select **TCP**.
6. Enter:

```text
8080
```

7. Select **Allow the connection**.
8. Select **Private**.
9. Name it:

```text
Tomcat 8080
```

10. Finish.

### Step 5: Check Network Type

Make sure Wi-Fi is set to **Private Network**:

1. Open **Settings**.
2. Go to **Network & Internet**.
3. Click your Wi-Fi.
4. Select **Private network**.

## 16. Common Errors And Fixes

### Port 8080 Already In Use

Error:

```text
Address already in use: bind
```

Fix:

1. Stop the other server using port `8080`.
2. Or change Tomcat port.

Open:

```text
C:\apache-tomcat-9.0.XX\conf\server.xml
```

Find:

```xml
<Connector port="8080" protocol="HTTP/1.1"
```

Change to:

```xml
<Connector port="9090" protocol="HTTP/1.1"
```

Then open:

```text
http://localhost:9090/ComplaintManagementSystem
```

### MySQL Access Denied

Error:

```text
Access denied for user 'root'@'localhost'
```

Fix:

1. Check MySQL username/password.
2. Update `DBConnection.java`.
3. Rebuild WAR.
4. Redeploy to Tomcat.

### Database Not Found

Error:

```text
Unknown database 'complaint_db'
```

Fix:

Run:

```sql
SOURCE D:/path/to/ComplaintManagementSystem/database.sql;
```

### Page Not Found

Check URL:

```text
http://localhost:8080/ComplaintManagementSystem
```

Check WAR name:

```text
ComplaintManagementSystem.war
```

If the WAR file name is different, the URL will also be different.

### Maven Build Fails

Run:

```bash
mvn clean
mvn dependency:resolve
mvn clean package
```

Make sure internet is connected because Maven downloads dependencies.

## 17. How To Upload Changes Back To GitHub

After editing project files:

```bash
git status
git add .
git commit -m "Update setup guide and project files"
git push
```

If first push:

```bash
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/ComplaintManagementSystem.git
git push -u origin main
```

## 18. Project Files To Explain In Viva

Important files:

```text
pom.xml
database.sql
src/main/java/com/cms/dao/DBConnection.java
src/main/java/com/cms/dao/UserDAO.java
src/main/java/com/cms/dao/ComplaintDAO.java
src/main/java/com/cms/servlet/LoginServlet.java
src/main/java/com/cms/servlet/AddComplaintServlet.java
src/main/java/com/cms/filter/AuthFilter.java
src/main/webapp/index.jsp
src/main/webapp/login.jsp
src/main/webapp/user/dashboard.jsp
src/main/webapp/admin/dashboard.jsp
src/main/webapp/staff/dashboard.jsp
```

Short explanation:

- JSP files create the user interface.
- Servlets receive form requests and control flow.
- DAO classes handle database operations.
- Model classes store data.
- JDBC connects Java with MySQL.
- `AuthFilter` protects pages based on role.
- `database.sql` creates all tables.
- Tomcat runs the web application.
