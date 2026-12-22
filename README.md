## Student Performance Management System – SQL Project

### About the Project
The Student Performance Management System is a MySQL-based database project designed to manage student records, faculty, courses, enrollments, attendance, and grades.

The project contains seven relational tables and uses SQL queries to manage records, analyze student performance, and calculate attendance percentages.

### Technologies Used
- MySQL
- SQL

### Database Tables
1. **Departments:** Stores department names and IDs.
2. **Students:** Stores student details such as name, email, date of birth, and admission date.
3. **Faculty:** Stores faculty details and department information.
4. **Courses:** Stores course names and assigned faculty members.
5. **Enrollments:** Stores student course enrollments and enrollment dates.
6. **Attendance:** Stores daily attendance records for each student and course.
7. **Grades:** Stores marks obtained and grades for each student and course.

### Key Features
- Create and manage a relational database.
- Perform CRUD operations (INSERT, SELECT, UPDATE, DELETE).
- Use Primary Keys, Foreign Keys, and constraints.
- Filter and sort records using WHERE, BETWEEN, ORDER BY, and LIMIT.
- Calculate statistics using SUM(), COUNT(), AVG(), MAX(), and MIN().
- Group and filter results using GROUP BY and HAVING.
- Retrieve related records using INNER, LEFT, and RIGHT JOIN.
- Simulate a FULL OUTER JOIN using UNION.
- Use subqueries to find students with above-average marks.
- Format dates and calculate years since admission.
- Manipulate text using UPPER(), TRIM(), and IFNULL().
- Rank students and calculate running totals using window functions.
- Categorize student performance and attendance using CASE expressions.

### How to Run
1. Install MySQL Server 8.0 or later and MySQL Workbench.
2. Open MySQL Workbench and connect to your server.
3. Open the project SQL file in a new query tab.
4. Execute the database creation, table creation, and sample data statements in sequence.
5. Run the remaining queries individually to view their results.

### Learning Outcomes
- Understanding of relational database design.
- Practical knowledge of MySQL queries and constraints.
- Experience with joins, subqueries, and aggregate functions.
- Understanding of window functions and CASE expressions.
- Improved skills in analyzing student performance and attendance.

### Conclusion
This project demonstrates how SQL can be used to manage academic records and analyze student performance. It provides hands-on practice with basic and advanced SQL concepts.

### Project Structure
SQL_practical_test/
├── Student_performence_attendence_tracker.sql
└── README.md

Created by: Hetvi Patel
