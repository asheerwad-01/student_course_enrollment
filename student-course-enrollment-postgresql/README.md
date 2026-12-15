# Student Course Enrollment Management (PostgreSQL)

A beginner-friendly relational database project built with PostgreSQL. It stores student details, course information, and enrollment records, then uses SQL queries to produce simple reports.

## Project overview

A small training institute needs a straightforward way to keep track of its students, courses, and enrollments. This project models that information in three related tables:

- **students** — student name, email, and city.
- **courses** — course name and fee.
- **enrollments** — which student enrolled in which course and on what date.

## SQL concepts demonstrated

- Database tables and relational schema design
- Primary keys and identity columns
- Foreign key constraints
- `UNIQUE` and `CHECK` constraints
- `INSERT` and `SELECT`
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions such as `COUNT`
- `GROUP BY` and `HAVING`
- Sorting results with `ORDER BY`
- Basic revenue estimation using arithmetic

## Requirements

- PostgreSQL 13 or later
- pgAdmin 4, or the PostgreSQL command-line client (`psql`)

## How to run with pgAdmin 4

1. Open pgAdmin and connect to your PostgreSQL server.
2. Right-click **Databases** and select **Create → Database**.
3. Name the database `student_course_db` and save.
4. Select `student_course_db`, then open **Tools → Query Tool**.
5. Open `student_course_management.sql` in the Query Tool (or paste its contents).
6. Click **Execute/Refresh** (lightning icon) to run the script.
7. Expand **Schemas → public → Tables** to see `students`, `courses`, and `enrollments`.

> The SQL script creates the tables and sample records inside the database you are connected to. Create `student_course_db` first; the script does not attempt to switch databases.

## How to run with psql

Create the database once:

```bash
createdb -U postgres student_course_db
```

Then run the script:

```bash
psql -U postgres -d student_course_db -f student_course_management.sql
```

If your PostgreSQL username is not `postgres`, replace it with your own username.

## Expected reports

The script runs five example reports:

1. All students.
2. Each student's enrolled courses and enrollment dates.
3. Enrollment count for every course, including courses with zero enrollments.
4. Students enrolled in more than one course.
5. Estimated revenue per course, based on course fee multiplied by enrollment count.

## Project structure

```text
student-course-enrollment-postgresql/
├── README.md
└── student_course_management.sql
```

## Notes

- The sample records are fictional and are included only to demonstrate the queries.
- The setup script drops the three project tables before recreating them. Running it again will reset those tables and their sample data.
- `expected_revenue` is a simple estimate based on the listed course fee and number of enrollments; it does not account for discounts, refunds, or payment status.

## Author

Add your name and GitHub profile here if you want to personalize this repository.
