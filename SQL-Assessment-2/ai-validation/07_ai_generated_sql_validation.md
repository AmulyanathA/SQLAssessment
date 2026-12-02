# Part F & Task 6 – AI-Generated SQL Validation

## Q41. Join Employee and Department
- **AI Query:**
  ```sql
  SELECT e.Employee_Name, d.Department_Name
  FROM Employee e
  JOIN Department d ON e.Department_ID = d.Department_ID;
