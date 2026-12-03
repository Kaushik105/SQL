# MySQL 8.0 — Revision Guide (Assignments 01–10)

This guide summarizes every core SQL concept, mental model, edge case, and bug we solved across Assignments 01–10 so you can revise everything in one place.

---

## 1. Docker & MySQL Terminal Workflow

- **Interactive MySQL shell inside Docker:**
  ```bash
  docker exec -it mysql mysql -u root -p
  ```
  - `-i` keeps standard input open; `-t` allocates an interactive terminal (`mysql>` prompt).
- **Running a `.sql` script file from your terminal:**
  ```bash
  docker exec -i mysql mysql -u root -p -t -v < 01_assignment.sql
  ```
  - Omit `-t` on `docker exec` when redirecting `< file.sql`; put `-t -v` on the inner `mysql` client to keep ASCII table borders and echo queries.
- **Isolate each assignment in its own database:**
  ```sql
  CREATE DATABASE IF NOT EXISTS assignment_01;
  USE assignment_01;
  ```
  Prevents table-name collisions across assignments (e.g., `DEPARTMENT` appears in both 01 and 02; `STUDENT` appears in 01, 08, and 10).

---

## 2. Schema Design, Data Types & Constraints (DDL)

### Parent vs. Child Table Order (Referential Integrity)
- Always **create** and **populate** the parent table before the child table:
  - `DEPARTMENT` before `STUDENT` (01)
  - `DEPARTMENT` before `EMPLOYEE` (02)
  - `BRANCH` before `ACCOUNT` (03)
  - `BOOK` before `ISSUE` (04)
  - `DOCTOR` before `PATIENT` (05)
  - `CUSTOMER` before `ORDERS` (07)
  - `STUDENT` & `COURSE` before `ENROLLMENT` (10)

### Choosing Data Types by Domain
| Data | Best Type | Why |
| :--- | :--- | :--- |
| Variable-length names/text | `VARCHAR(n)` | Stores only actual length (unlike `CHAR(n)` which pads spaces). Always size generously (e.g., `'Computer Science'` needs `>= 16` chars). |
| Fixed 1-char codes | `CHAR(1)` / `VARCHAR(1)` | Good for `'M'` / `'F'`. |
| Phone numbers | `VARCHAR(10)` or `VARCHAR(15)` | **Never** `INT`—phones have leading zeros, `+91`/hyphens, and never need arithmetic. |
| Money / currency | `DECIMAL(12, 2)` (or `INT`) | `FLOAT`/`DOUBLE` causes binary rounding errors; `DECIMAL` is exact base-10. |
| Dates / Times / Years | `DATE`, `TIME`, `YEAR` / `INT` | `DATE` = `'YYYY-MM-DD'`, `TIME` = `'HH:MM:SS'`, `YEAR` = `1901–2155`. |

### Keys & Constraints
- **`PRIMARY KEY`**: Uniquely identifies each row (`NOT NULL` + `UNIQUE`). Required on the parent column for an InnoDB foreign key to reference it.
- **`FOREIGN KEY`**: Always wrap the column list in parentheses:
  ```sql
  FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
  ```
- **Self-Referencing Foreign Key** (`EMPLOYEE.Manager_ID` → `EMPLOYEE.Emp_ID`, Assignment 02):
  - The top boss has no manager, so `Manager_ID` **must allow `NULL`** (do **not** mark it `NOT NULL`).
  - Insert managers *before* employees who report to them.
- **Many-to-Many (M:N) Junction Table** (`STUDENT` ↔ `ENROLLMENT` ↔ `COURSE`, Assignment 10):
  - When one student takes many courses and one course has many students, a middle table holds foreign keys to both parents.
- **`UNIQUE` & `CHECK`** (enforced in MySQL 8.0):
  - `UNIQUE` prevents duplicates on domain keys like `IFSC_Code` or `Email`.
  - `CHECK` enforces domain rules like `CHECK (Salary > 0)`, `CHECK (Balance >= 0)`, `CHECK (Stock_Quantity >= 0)`.

---

## 3. Inserting Data (`INSERT`)

- **SQL is positional, not JSON:** List column names once (or omit them if providing *all* columns in exact `CREATE TABLE` order)—never `"col": val`.
- **Single quotes `'...'`** are standard SQL for strings and dates (`'Computer Science'`, `'2025-01-10'`).
- **Missing/unknown values** use unquoted `NULL` (never `'null'`).
- **Two valid styles:**
  - `INSERT INTO TABLE_NAME VALUES (...), (...);` — shorter for notebooks when inserting every column in order.
  - `INSERT INTO TABLE_NAME (col1, col2) VALUES (...);` — required if skipping `AUTO_INCREMENT`/`DEFAULT` columns; safer in production code.

---

## 4. SQL Logical Execution Order (The Core Mental Model)

You *write* `SELECT` first, **but MySQL executes clauses in this order:**

1. **`FROM` & `JOIN`** — builds the combined working table.
2. **`WHERE`** — filters **individual rows** *before* grouping.
3. **`GROUP BY`** — splits surviving rows into buckets and computes aggregates (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`).
4. **`HAVING`** — filters **groups/buckets** *after* aggregation.
5. **`SELECT`** — evaluates expressions, `DISTINCT`, and column aliases.
6. **`ORDER BY`** — sorts the final result.
7. **`LIMIT` / `OFFSET`** — slices the sorted rows.

**Why this explains 4 common mistakes:**
- You **cannot** write `WHERE COUNT(*) > 2` because `COUNT(*)` doesn't exist at step 2 (`WHERE`); use `HAVING` at step 4.
- You **cannot** put `WHERE` after `GROUP BY`—step 2 always comes before step 3.
- You **cannot** use a `SELECT` alias inside `WHERE` (step 5 hasn't run yet at step 2!).
- In MySQL 8.0 (`ONLY_FULL_GROUP_BY`), every non-aggregated column in `SELECT` must be in `GROUP BY` (or functionally dependent on a `PRIMARY KEY` in `GROUP BY`).

---

## 5. Filtering, Precedence, Patterns & Dates (`WHERE`)

- **Never hardcode IDs from memory:** Don't write `WHERE Dept_ID = 101` when asked for `"Computer Science"`. Join `DEPARTMENT` (or use a subquery) and filter `Dept_Name = 'Computer Science'`.
- **Operator Precedence (`AND` binds tighter than `OR`):**
  - Bug: `Salary > 40000 AND Designation = 'Manager' OR Designation = 'Developer'`
    → evaluates as `(Salary > 40000 AND Manager) OR Developer` (lets low-paid Developers through!).
  - Fix: `Salary > 40000 AND (Designation = 'Manager' OR Designation = 'Developer')` or `Designation IN ('Manager', 'Developer')`.
- **Ranges:** `BETWEEN a AND b` is **inclusive** (`>= a AND <= b`).
- **Pattern Matching (`LIKE`):** `%` matches **0 or more** characters; `_` matches **exactly 1** character (`'A%'` starts with A; `'%a'` ends with a).
- **`NULL` Comparisons:** Always use `IS NULL` / `IS NOT NULL`, never `= NULL` (in SQL 3-valued logic, `NULL = NULL` is `UNKNOWN`, not `TRUE`).
- **Date Functions:** `MONTH(col)` extracts `1–12`; `YEAR(col)` extracts the 4-digit year (always check *both* when filtering a specific month and year!).

---

## 6. Joins (`INNER JOIN`, `LEFT JOIN`, 3-Table Joins)

- **Qualify columns in `SELECT`:** Avoid `SELECT *` across joined tables (it duplicates join keys like `Dept_ID`). Use `S.*` or explicit columns (`S.Student_Name, D.Dept_Name`).
- **`INNER JOIN`:** Keeps only rows with matches in **both** tables (drops empty departments or unbooked trains).
- **Finding Unmatched Parents (`LEFT JOIN ... IS NULL`):**
  - Put the parent table on the **left**: `DEPARTMENT D LEFT JOIN EMPLOYEE E ON D.Dept_ID = E.Dept_ID`.
  - Unmatched parents stay in the result with `NULL` in all right-table columns.
  - Filter with `WHERE E.Emp_ID IS NULL` (used for departments with no employees or books never issued).
- **3-Table Join:** Chain two `INNER JOIN`s through the junction table: `STUDENT` → `ENROLLMENT` → `COURSE`.

---

## 7. Aggregation, Grouping & Conditional Aggregation

- **`COUNT(*)` vs `COUNT(col)`:**
  - `COUNT(*)` counts **rows** (including rows where right-side columns are `NULL`).
  - `COUNT(col)` counts **non-`NULL` values** in `col`.
  - *Crucial case:* With `DEPARTMENT LEFT JOIN EMPLOYEE`, an empty department has 1 `NULL`-padded row → `COUNT(*)` gives `1`, while `COUNT(E.Emp_ID)` gives `0` (`HAVING COUNT(E.Emp_ID) = 0`).
- **Always select the grouping column** (e.g., `SELECT Category, COUNT(*), ... GROUP BY Category`) so the output identifies each group.
- **Counting categories per entity (Assignment 09 — 4 ways):**
  1. **Two-column `GROUP BY` (Tall):** `GROUP BY T.Train_No, T.Train_Name, R.Booking_Status` — short, one row per `(Train, Status)`, omits `0`s.
  2. **Conditional Aggregation (Wide Pivot, Standard SQL):**
     ```sql
     SUM(CASE WHEN R.Booking_Status = 'Confirmed' THEN 1 ELSE 0 END) AS Confirmed
     ```
     Pair with `LEFT JOIN` to display `0`s side-by-side in one row per train.
  3. **`COUNT(CASE WHEN ... THEN 1 END)`:** No `ELSE` returns `NULL` for non-matches, and `COUNT` skips `NULL`.
  4. **Correlated subqueries in `SELECT`:** One `(SELECT COUNT(*) ...)` per status column—no `GROUP BY` needed.

---

## 8. Subqueries, `DISTINCT`, Ties & Derived Tables

- **Nth Highest Distinct Value + Tied Rows (Assignment 02):**
  - **Portable (2-level `MAX`):**
    ```sql
    WHERE Salary = (
      SELECT MAX(Salary) FROM EMPLOYEE
      WHERE Salary < (SELECT MAX(Salary) FROM EMPLOYEE)
    )
    ```
  - **MySQL `DISTINCT` + `LIMIT/OFFSET`:**
    ```sql
    WHERE Salary = (
      SELECT DISTINCT Salary FROM EMPLOYEE ORDER BY Salary DESC LIMIT 1 OFFSET 1
    )
    ```
    `DISTINCT` is mandatory when multiple employees share the top salary—otherwise `OFFSET 1` returns the top salary again!
- **Group with Maximum Count Including Ties (Assignment 05):**
  - `ORDER BY COUNT(*) DESC LIMIT 1` drops ties!
  - Instead use `HAVING COUNT(*) >= ALL (SELECT COUNT(*) FROM PATIENT GROUP BY Doctor_ID)` **or** `HAVING COUNT(*) = (SELECT MAX(cnt) FROM (SELECT COUNT(*) AS cnt FROM PATIENT GROUP BY Doctor_ID) AS t)`.
  - **Derived table rule:** Every subquery in `FROM (...)` **must have an alias** (`AS t`) in MySQL (`ERROR 1248` otherwise).
- **Per-Group Maximum Including Ties (Correlated Subquery, Assignment 08):**
  - Use **different aliases** (`R1` outer, `R2` inner) so the inner query correlates to the outer row (`WHERE R2.Subject_Name = R1.Subject_Name`). Reusing the same alias shadows the outer table and computes a global max instead!
  - Do **not** add an outer `GROUP BY Subject_Name`—that violates `ONLY_FULL_GROUP_BY` and hides ties.
- **Prevent Duplicate Output Rows:** Use `SELECT DISTINCT` when a join can match the same entity across multiple child rows (e.g., a student scoring `> 75%` in two subjects).

---

## 9. `EXISTS`, `NOT EXISTS` & Relational Division

- **`EXISTS` / `NOT EXISTS`:** Think of it as a yes/no detector running per outer row (`SELECT 1 FROM ... WHERE ...`). It only checks whether *at least one* matching row exists.
- **Relational Division ("Enrolled in EVERY course of type X", Assignment 10e):**
  - SQL has no `FOR ALL`, so use **double negation** ("all = none missing"):
    > *"Student `S` took **every** Core course"* ≡ *"There does **NOT** exist a Core course `C` that Student `S` has **NOT** enrolled in."*
  - **3-Layer Pattern:**
    ```sql
    SELECT S.*
    FROM STUDENT AS S
    WHERE NOT EXISTS (                       -- Layer 2: any missed Core course?
      SELECT 1
      FROM COURSE AS C
      WHERE C.Course_Type = 'Core'
        AND NOT EXISTS (                     -- Layer 3: is S enrolled in C?
          SELECT 1
          FROM ENROLLMENT AS E
          WHERE E.Student_ID = S.Student_ID
            AND E.Course_ID = C.Course_ID
        )
    );
    ```
  - **Mental Trace:**
    - `Aarav` (`1`) took `C101`, `C102`, `C103` → Layer 3 returns false for every Core course → Layer 2 finds **0** missed courses → outer `NOT EXISTS` is **TRUE** (`Aarav` passes).
    - `Kabir` (`3`) took `C101`, `C102`, but missed `C103` → Layer 3 returns true for `C103` → Layer 2 finds `C103` → outer `NOT EXISTS` is **FALSE** (`Kabir` is excluded).
  - **Bonus tips from Assignment 10:**
    - **Avoid extra joins when the junction table already has the ID:** In 10(d), counting students per course only needs `COURSE` + `ENROLLMENT` (`COUNT(E.Student_ID)`), not a 3rd join to `STUDENT`.
    - **Vacuous truth note:** If `COURSE` had *zero* `'Core'` courses, `NOT EXISTS` would treat every student as missing 0 courses (returning all students). Adding `AND EXISTS (SELECT 1 FROM COURSE WHERE Course_Type = 'Core')` guards against an empty target set if needed.

---

## 10. Modifying Data (`UPDATE` & `DELETE`)

- **Always include `WHERE`**—omitting `WHERE` updates or deletes every row in the table! Test your `WHERE` condition with a `SELECT` first.
- If MySQL Safe Updates (`SQL_SAFE_UPDATES = 1`) blocks a non-key `WHERE` (`ERROR 1175`), run `SET SQL_SAFE_UPDATES = 0;` for that session.

---

## 11. Common MySQL Errors Quick Reference

| Error | Meaning | Typical Fix |
| :--- | :--- | :--- |
| `ERROR 1064` | SQL syntax error | Missing `()` on `FOREIGN KEY (col)`, missing `;`, `COUNT(alias.*)`, or `WHERE` placed after `GROUP BY`. |
| `ERROR 1452` | Foreign key constraint fails | Child row references a parent ID not yet inserted—insert parent table rows first! |
| `ERROR 1822` | Missing index in referenced table | Add `PRIMARY KEY` (or `UNIQUE`) on the referenced column in the parent table. |
| `ERROR 1055` | `ONLY_FULL_GROUP_BY` violation | Add non-aggregated `SELECT` columns to `GROUP BY`. |
| `ERROR 1248` | Derived table needs alias | Add `AS t` after `FROM (SELECT ...)`. |
| `ERROR 1175` | Safe update mode blocked `UPDATE`/`DELETE` | Use a key in `WHERE`, or run `SET SQL_SAFE_UPDATES = 0;`. |
