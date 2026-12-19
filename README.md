# Data Transformer SQL Project

A MySQL SQL practice project that creates the `Transformer` database and demonstrates table creation, data insertion, joins, correlated subqueries, date/string functions, aggregation, ranking, and conditional expressions.

## Project Structure

```text

|-- main.sql
|-- output.txt
`-- README.md
```

- `main.sql` - Database setup, sample data, and example queries.
- `output.txt` - Recorded MySQL terminal output from executing the scripts and queries.
- `README.md` - Project documentation and usage instructions.

## Database Schema

The project creates a database named `Transformer` with three tables.

### Customers

| Column | Type | Description |
|---|---|---|
| `customerID` | `INT` | Auto-incrementing primary key |
| `FirstName` | `VARCHAR(49)` | Customer first name |
| `LastName` | `VARCHAR(49)` | Customer last name |
| `Email` | `VARCHAR(99)` | Unique customer email |
| `RegistrationDate` | `DATE` | Customer registration date |

### Orders

| Column | Type | Description |
|---|---|---|
| `OrderID` | `INT` | Auto-incrementing primary key |
| `customerID` | `INT` | Foreign key referencing `Customers.customerID` |
| `OrderDate` | `DATE` | Order date |
| `TotalAmount` | `DECIMAL(10,2)` | Order amount |

### Employees

| Column | Type | Description |
|---|---|---|
| `EmployeeID` | `INT` | Auto-incrementing primary key |
| `FirstName` | `VARCHAR(59)` | Employee first name |
| `LastName` | `VARCHAR(69)` | Employee last name |
| `Department` | `VARCHAR(39)` | Employee department |
| `HireDate` | `DATE` | Employee hire date |
| `Salary` | `DECIMAL(10,2)` | Employee salary |

## SQL Topics Covered

- Database and table creation
- Primary and foreign keys
- Unique constraints
- Inner, left, right, and full outer join emulation
- Correlated subqueries
- Date functions: `YEAR`, `MONTH`, `DATEDIFF`, and `DATE_FORMAT`
- String functions: `CONCAT`, `REPLACE`, `UPPER`, `LOWER`, and `TRIM`
- Aggregate function: `SUM`
- Window function: `RANK() OVER`
- Conditional categorization with `CASE`

## Requirements

- MySQL Server
- MySQL command-line client

## How to Run

Open MySQL and execute the script:

```sql
 source D:\huddy\main.sql
```

On Windows, you can also run it from Command Prompt or PowerShell:

```powershell
mysql -u root -p
mysql> SOURCE C:/Users/ADNAN/OneDrive/Desktop/Sql/main.sql;
```

Alternatively, import the file through a MySQL-capable IDE such as MySQL Workbench.

## Important Notes

- `main.sql` uses fixed values for customer, order, and employee primary keys where applicable.
- It is intended primarily for a fresh database. Re-running the complete script in a database that already contains the inserted records can produce duplicate-key errors.
- The customer and order insert sections do not use `INSERT IGNORE`; rerunning them will fail on duplicate unique or primary keys.
- For a clean rerun, drop the database first:

```sql
DROP DATABASE IF EXISTS Transformer;
SOURCE C:/Users/ADNAN/OneDrive/Desktop/Sql/main.sql;
```

## Example Outputs

`output.txt` contains recorded terminal results, including:

- Customers matched and unmatched with orders
- Inner, left, right, and combined join results
- Orders above the average for their customer
- Employees above the average salary in their department
- Date, string, aggregate, ranking, and conditional query results

## Author

**Bhargav**