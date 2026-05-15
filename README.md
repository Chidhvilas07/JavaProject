# Hostel Management System – Setup Guide
### Java EE | JSP & Servlets | MySQL | Apache Tomcat 9 | Eclipse IDE

---

## Prerequisites
| Tool | Version |
|------|---------|
| Eclipse IDE | Enterprise Edition (EE) |
| Apache Tomcat | 9.x |
| Java JDK | 8 or above |
| MySQL Server | 5.7 / 8.x |
| MySQL Connector/J | 8.x (JAR) |

---

## Step 1 – Create the Database

1. Open **MySQL Workbench** or MySQL CLI.
2. Run the script: `hosteldb_setup.sql`
   ```
   source /path/to/hosteldb_setup.sql;
   ```
3. This creates the `hosteldb` database and the `HostelStudents` table with sample data.

---

## Step 2 – Configure the Database Credentials

Open `src/com/dao/HostelDAO.java` and update these constants:

```java
private static final String URL      = "jdbc:mysql://localhost:3306/hosteldb?useSSL=false&serverTimezone=UTC";
private static final String USER     = "root";       // ← your MySQL username
private static final String PASSWORD = "root";       // ← your MySQL password
```

---

## Step 3 – Import into Eclipse

1. Open Eclipse → **File → Import → Existing Projects into Workspace**
2. Select the `HostelWebApp` root folder → Click **Finish**
3. Right-click the project → **Properties → Java Build Path → Libraries**
4. Add the following JARs to `WEB-INF/lib/`:
   - `mysql-connector-j-8.x.x.jar` (MySQL JDBC driver)
   - `javax.servlet-api-4.x.x.jar` (if not using Tomcat's built-in)
5. Ensure JARs are on the **Build Path**.

---

## Step 4 – Configure Tomcat Server

1. In Eclipse: **Window → Preferences → Server → Runtime Environments → Add**
2. Select **Apache Tomcat v9.0** → Browse to your Tomcat installation folder → Finish
3. Right-click the project → **Run As → Run on Server** → Select Tomcat 9 → Finish

---

## Step 5 – Access the Application

Open a browser and navigate to:

```
http://localhost:8080/HostelWebApp/
```

---

## Project Structure

```
HostelWebApp/
├── WebContent/
│   ├── css/
│   │   └── style.css              ← Global stylesheet (Navy & Gold theme)
│   ├── header.jsp                 ← Shared navigation header
│   ├── footer.jsp                 ← Shared footer
│   ├── index.jsp                  ← Dashboard home page
│   ├── studentadd.jsp             ← Add student form
│   ├── studentupdate.jsp          ← Update student form
│   ├── studentdelete.jsp          ← Delete student form
│   ├── studentdisplay.jsp         ← View all / single student
│   ├── reports.jsp                ← Redirect to report_form
│   ├── report_form.jsp            ← Report selection & criteria
│   └── report_result.jsp          ← Report output table
├── src/
│   └── com/
│       ├── dao/
│       │   └── HostelDAO.java     ← All DB operations
│       ├── model/
│       │   └── Student.java       ← Student POJO
│       └── servlet/
│           ├── AddStudentServlet.java
│           ├── UpdateStudentServlet.java
│           ├── DeleteStudentServlet.java
│           ├── DisplayStudentsServlet.java
│           ├── ReportServlet.java
│           └── ReportCriteriaServlet.java
├── WEB-INF/
│   └── web.xml                    ← Servlet mappings
└── hosteldb_setup.sql             ← Database setup script
```

---

## Features

| Module | Description |
|--------|-------------|
| **Add Student** | Register new hostel residents with full details |
| **Update Student** | Search by ID and modify any field |
| **Delete Student** | Remove a student record (with confirmation) |
| **View Students** | Browse all students or search by ID |
| **Report – Pending Fees** | List all students with outstanding dues |
| **Report – Room Occupancy** | View all students in a specific room |
| **Report – Admission Period** | Filter students admitted within a date range |

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `ClassNotFoundException: com.mysql.cj.jdbc.Driver` | Add MySQL Connector JAR to `WEB-INF/lib` and build path |
| Cannot connect to database | Verify MySQL is running; check URL, username, password in `HostelDAO.java` |
| 404 on servlet URL | Ensure `web.xml` mappings match `@WebServlet` annotations |
| JSP import errors | Ensure project facets include **Dynamic Web Module 4.0** and **Java 8+** |
