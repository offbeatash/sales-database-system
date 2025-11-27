# Sales Database System

A comprehensive SQL database implementation demonstrating relational database design, constraints, joins, and data analytics for a sales management system.

## 📊 Overview

This project implements a complete database schema for managing sales operations, including salesman records, customer information, and order tracking. It showcases advanced SQL concepts including:

- Database schema design with proper relationships
- Constraint implementation (Primary Keys, Foreign Keys, NOT NULL, DEFAULT)
- Complex queries with JOINs and SET operations
- Data filtering and analytics

## 🗄️ Database Schema

### Tables

**Salesman**
- `SalesmanId` (INT, PRIMARY KEY)
- `Name` (VARCHAR)
- `Commission` (DECIMAL)
- `City` (VARCHAR, DEFAULT: 'Texas')
- `Age` (INT)

**Customer**
- `SalesmanId` (INT, FOREIGN KEY)
- `CustomerId` (INT)
- `CustomerName` (VARCHAR, NOT NULL)
- `PurchaseAmount` (INT)

**Orders**
- `OrderId` (INT)
- `CustomerId` (INT)
- `SalesmanId` (INT)
- `OrderDate` (DATE)
- `Amount` (MONEY)

### Relationships
- Customer → Salesman (Many-to-One via `SalesmanId`)
- Orders → Customer (Many-to-One via `CustomerId`)

## 🚀 Features Implemented

### 1. Data Definition Language (DDL)
- **Table Creation**: Created three normalized tables with appropriate data types
- **Constraints**: 
  - Primary key on `Salesman.SalesmanId`
  - Foreign key relationship between `Customer` and `Salesman`
  - NOT NULL constraint on `CustomerName`
  - DEFAULT constraint on `City` column

### 2. Data Manipulation Language (DML)
- **INSERT Operations**: Populated tables with sample data
- **Data Integrity**: Added missing salesman records to maintain referential integrity

### 3. Advanced Queries

**Pattern Matching**
- Filter customers whose names end with 'N' and have purchases > $500

**SET Operations**
- `UNION`: Retrieve unique SalesmanIds from multiple tables
- `INTERSECT`: Find common SalesmanIds between tables

**JOIN Operations**
- **INNER JOIN**: Match orders with customer and salesman data with purchase amount filtering ($500-$1500)
- **RIGHT JOIN**: Comprehensive salesman-order analysis including salesmen without orders

## 💡 Query Examples

### Analytics Query
```sql
-- Get order details with salesman info for mid-range purchases
SELECT OrderDate, S.Name, C.CustomerName, S.Commission, S.City
FROM Orders O
JOIN Customer C ON O.CustomerId = C.CustomerId
JOIN Salesman S ON C.SalesmanId = S.SalesmanId
WHERE O.Amount BETWEEN 500 AND 1500;
```

### Data Integrity Query
```sql
-- Pattern-based customer filtering
SELECT * FROM Customer 
WHERE CustomerName LIKE '%N'
AND PurchaseAmount > 500;
```

## 📈 Use Cases

This database design supports:
- **Sales Performance Tracking**: Monitor individual salesman performance through commission and order amounts
- **Customer Analytics**: Analyze customer purchasing patterns and relationships
- **Order Management**: Track order history with date-based queries
- **Territory Analysis**: Evaluate sales performance by city/region

## 🛠️ Technical Highlights

- **Referential Integrity**: Proper foreign key constraints ensure data consistency
- **Data Validation**: NOT NULL constraints prevent incomplete records
- **Default Values**: Smart defaults reduce data entry requirements
- **Normalized Design**: Reduces data redundancy and improves data integrity

## 📝 Usage

1. Execute the SQL file in your preferred SQL environment (SQL Server, MySQL, PostgreSQL)
2. The script handles table creation, data seeding, and constraint application automatically
3. Sample queries demonstrate common analytical operations

## 🔧 Database Compatibility

- Designed for SQL Server (using `MONEY` type and T-SQL syntax)
- Can be adapted for other RDBMS with minor syntax modifications

## 📚 Learning Outcomes

This project demonstrates proficiency in:
- Relational database design principles
- SQL constraint implementation
- Complex query construction
- Data integrity maintenance
- JOIN operations and set theory in SQL

---

**Note**: This is a demonstration project showcasing SQL database design and query capabilities.
