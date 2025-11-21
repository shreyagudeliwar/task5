# SQL Joins (Inner, Left, Right, Full)

## 📌 Objective
Learn to merge data from multiple tables using different types of SQL JOIN operations.

---

## 🗂️ Tables Used
### **Customers**
| Column | Type |
|--------|------|
| customer_id | INT (PK) |
| customer_name | VARCHAR(50) |
| city | VARCHAR(50) |

### **Orders**
| Column | Type |
|--------|------|
| order_id | INT (PK) |
| customer_id | INT (FK) |
| product | VARCHAR(50) |
| amount | INT |

---

## 🔧 JOIN Types Demonstrated

### 🔹 **INNER JOIN**
Returns matching records from both tables.

### 🔹 **LEFT JOIN**
Returns all records from the left table (Customers), and matched records from the right table (Orders).

### 🔹 **RIGHT JOIN**
Returns all records from the right table (Orders), and matched records from the left table (Customers).  
*(Available in MySQL only)*

### 🔹 **FULL OUTER JOIN**
Returns all records when there is a match in either table.  
Not directly supported in MySQL/SQLite — implemented using **UNION**.

---

## 📄 Included SQL Operations
- CREATE TABLE
- INSERT sample data
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN (via UNION)

---


