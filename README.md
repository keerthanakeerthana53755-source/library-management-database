# 📚 Library Management Database

| Field | Details |
|---|---|
| **Intern ID** | *(fill in your Intern ID here)* |
| **Full Name** | *(fill in your name here)* |
| **No. of Weeks** | *(fill in duration, e.g. 4 weeks)* |
| **Project Name** | Library Management Database |
| **Project Scope** | Design and implement a relational database to manage a library's books, members, and book issue/return transactions, including automated fine tracking, availability updates via triggers, and reporting queries. |

## 📌 Project Overview
This project models a simple **Library Management System** using MySQL. It tracks:
- Book catalog (with authors and categories)
- Library members
- Book issue and return transactions with automatic fine calculation
- Real-time book availability using database triggers

## 🗂️ Database Design
**Tables:**
1. `authors` – author details
2. `categories` – book genres/categories
3. `books` – book catalog with stock info
4. `members` – registered library members
5. `book_issues` – issue/return transaction log

**Relationships:**
- `books.author_id` → `authors.author_id`
- `books.category_id` → `categories.category_id`
- `book_issues.book_id` → `books.book_id`
- `book_issues.member_id` → `members.member_id`

## ⚙️ Features Implemented
- ✅ Normalized schema (3NF) with foreign key constraints
- ✅ Triggers to auto-update `available_copies` on issue/return
- ✅ View (`book_availability_view`) for quick catalog overview
- ✅ Reporting queries: overdue books, popular books, fine collection, category-wise stock

## 📁 Files in this Repository
| File | Description |
|---|---|
| `schema.sql` | Database & table creation script |
| `sample_data.sql` | Sample/dummy data for testing |
| `queries.sql` | Analysis queries, triggers, and view definitions |
| `screenshots/` | Output screenshots of query results |

## 🚀 How to Run
1. Install MySQL (or use any MySQL-compatible tool like MySQL Workbench / phpMyAdmin / XAMPP).
2. Run `schema.sql` to create the database and tables.
3. Run `sample_data.sql` to insert sample records.
4. Run `queries.sql` to create views/triggers and test the reporting queries.

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < queries.sql
```

## 📊 Sample Outputs
*(Add screenshots of query results here in the `screenshots/` folder and reference them below)*

Example: `screenshots/overdue_books.png`, `screenshots/available_books.png`

## 🛠️ Tech Stack
- **Database:** MySQL 8.0
- **Tools:** MySQL Workbench / Command Line

## 📄 Documentation
This project was built as part of a technical internship. It demonstrates core SQL concepts including joins, aggregate functions, triggers, views, and indexing for a real-world library use case.
