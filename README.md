# Smart Library Recommendation Database

A normalized (3NF) MySQL 8 relational database project for managing library books, members, issue/return transactions, overdue fines, analytical reports, and SQL-based book recommendations.

**Institution:** Uttaranchal Institute of Technology, Uttaranchal University, Dehradun  
**Subject:** Database Management System (TCS-201) — Group 19  
**Submitted by:** Namrata Khare (Roll No. 37) & Nawaneeth Jonnada (Roll No. 38)  
**Project Guide:** Pooja Verma

## Database Schema (3NF)
- **Members** (`member_id` PK, `name`, `email` UNIQUE, `phone`, `join_date`)
- **Categories** (`category_id` PK, `category_name` UNIQUE)
- **Authors** (`author_id` PK, `author_name`)
- **Books** (`book_id` PK, `title`, `author_id` FK, `category_id` FK, `total_copies`, `available_copies`)
- **Issues** (`issue_id` PK AUTO_INCREMENT, `member_id` FK, `book_id` FK, `issue_date`, `due_date`, `return_date`) — junction table resolving the many-to-many relationship between `Members` and `Books`.

## Key Features (`smart_library.sql`)
- **Sample Dataset:** 5 categories, 7 authors, 11 books, 6 members, and 25 issue records (returned, active, and overdue relative to `CURDATE()`).
- **CRUD & Constraints (Q1–Q7):** Join queries, `LIKE` search, inserts, updates, deletes, `CHECK` constraints, and `UNIQUE` email enforcement.
- **Transactions & Stored Procedures (Q8–Q9):** `START TRANSACTION` / `COMMIT` and stored procedures `IssueBook(member_id, book_id)` and `ReturnBook(member_id, book_id)` with validation.
- **Reports & Analytics (Q10–Q19):** Most borrowed books, category-wise borrowing, never-borrowed books, above-average borrowers (`HAVING` + subquery), overdue fines (Rs. 5/day via `DATEDIFF`), dashboard totals, and `v_popular_books` view.
- **Recommendations (Q20–Q21):**
  - **Q20 (Collaborative):** Books borrowed by members with overlapping reading history, excluding books already read by `@mid`.
  - **Q21 (Favourite Category):** Popular unread books in `@mid`'s most-borrowed category.

## Files
- `smart_library.sql` — Complete MySQL 8 script (schema, sample data, and queries Q1–Q21).
- `algorithms.md` — ER diagram (text), 3NF explanation, step-by-step query algorithms, and 10 viva Q&As.

## How to Run
1. Open **MySQL Workbench** or the **MySQL 8** command-line client.
2. Execute `smart_library.sql`:
   ```sql
   SOURCE smart_library.sql;
   ```
   *(To test the `UNIQUE` email error in Q7, run the commented `INSERT` line individually.)*
