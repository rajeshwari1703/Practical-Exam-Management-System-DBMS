# Practical Exam Management System (DBMS)

A relational database project built in MySQL to digitize and manage college practical examinations, schedules, marks, and student attendance.

## Database Structure (6 Linked Tables)
- **Student:** Stores student details (`student_id`, `student_name`, `roll_no`, `branch`, `year`)
- **Faculty:** Stores faculty details and assigned subjects
- **Subject:** Stores subject names and codes
- **Exam:** Manages exam dates and timings linked to subjects
- **PracticalMarks:** Records student marks and grades using Primary & Foreign keys
- **Attendance:** Tracks student attendance (`Present` / `Absent`) for each exam

## Technologies Used
- **Database:** MySQL 8.0
- **Concepts:** DDL, DML, Primary Key, Foreign Key, Relational Schema

## Output Preview
![MySQL Output](output.png)

