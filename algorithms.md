# Smart Library Recommendation Database - Algorithms and Theory

## 1. ER Diagram (Text Format)

### Entities and Keys
- **Members** (`member_id` PK, `name`, `email` UNIQUE, `phone`, `join_date`)
- **Categories** (`category_id` PK, `category_name` UNIQUE)
- **Authors** (`author_id` PK, `author_name`)
- **Books** (`book_id` PK, `title`, `author_id` FK, `category_id` FK, `total_copies`, `available_copies`)
- **Issues** (`issue_id` PK, `member_id` FK, `book_id` FK, `issue_date`, `due_date`, `return_date`)

### Relationships
- **Authors — Books**: One-to-Many (1:N). One author writes many books; each book has one author (`Books.author_id` references `Authors.author_id`).
- **Categories — Books**: One-to-Many (1:N). One category contains many books; each book belongs to one category (`Books.category_id` references `Categories.category_id`).
- **Members — Books**: Many-to-Many (M:N). One member can borrow many books over time, and one book can be borrowed by many members.
- **Issues** (junction table) resolves the M:N relationship into two 1:N relationships:
  - `Members (1) --- (N) Issues` (`Issues.member_id` references `Members.member_id`)
  - `Books (1) --- (N) Issues` (`Issues.book_id` references `Books.book_id`)

---

## 2. 3NF and Normalization Explanation

- **First Normal Form (1NF):** Every column holds a single atomic value, and there are no repeating groups. For example, we do not store a comma-separated list of borrowed book IDs inside `Members`; instead, each borrow is one row in `Issues`.
- **Second Normal Form (2NF):** Every table has a single-column primary key (`member_id`, `category_id`, `author_id`, `book_id`, `issue_id`), so there are no partial dependencies on part of a composite key.
- **Third Normal Form (3NF):** Non-key attributes depend only on the primary key and not on other non-key attributes (no transitive dependency).
  - Instead of storing `author_name` or `category_name` inside `Books` (which would repeat names and create update anomalies), they are separated into `Authors` and `Categories`, and `Books` stores only `author_id` and `category_id`.
  - `Issues` stores only `member_id`, `book_id`, and issue/return dates, without repeating member names or book titles.

---

## 3. Algorithms for Queries (Q1 to Q21)

### Q1: View all books with author and category
1. Read rows from `Books` (`b`).
2. Join `Authors` (`a`) on `b.author_id = a.author_id`.
3. Join `Categories` (`c`) on `b.category_id = c.category_id`.
4. Display book details with `author_name` and `category_name`, sorted by `b.book_id`.

### Q2: Search books by title using LIKE
1. Scan the `Books` table.
2. Filter rows where `title` matches `'%Clean%'`.
3. Return `book_id`, `title`, `total_copies`, and `available_copies`.

### Q3: Insert a new book
1. Provide values for `book_id`, `title`, `author_id`, `category_id`, `total_copies`, and `available_copies`.
2. MySQL checks foreign keys (`author_id`, `category_id`) and `CHECK` constraints (`total_copies > 0`, `available_copies >= 0`).
3. Insert the new row into `Books`.

### Q4: Insert a new member
1. Provide `member_id`, `name`, `email`, `phone`, and `join_date`.
2. MySQL checks that `member_id` is unique and `email` is not already used.
3. Insert the new row into `Members`.

### Q5: Update a member's phone number
1. Locate the row in `Members` where `member_id = 7`.
2. Set `phone` to `'9998887776'`.
3. Save the updated row.

### Q6: Delete the temporary book and member records
1. Delete the row from `Books` where `book_id = 12`.
2. Delete the row from `Members` where `member_id = 7`.
3. Confirm both temporary test rows are removed.

### Q7: Duplicate email test
1. Attempt to insert a new member using an `email` that already exists (`'aarav.sharma@college.edu'`).
2. MySQL checks the `UNIQUE` constraint on `Members.email`.
3. MySQL rejects the insert with a duplicate entry error.

### Q8: Issue book and return book as transactions
1. Start a transaction with `START TRANSACTION`.
2. Insert a new row in `Issues` with `return_date = NULL` and decrement `available_copies` in `Books` by 1, then run `COMMIT`.
3. Start a second transaction, update `return_date = CURDATE()` on the active issue, increment `available_copies` by 1, and run `COMMIT`.

### Q9: Stored procedures IssueBook and ReturnBook
1. For `IssueBook(p_member_id, p_book_id)`: check if member exists, book exists, member does not already hold the book (`return_date IS NULL`), and `available_copies > 0`.
2. If any check fails, return an error message; otherwise insert into `Issues` and decrement `available_copies`.
3. For `ReturnBook(p_member_id, p_book_id)`: find the active row in `Issues` where `return_date IS NULL`.
4. If not found, return an error message; otherwise set `return_date = CURDATE()` and increment `available_copies`.

### Q10: Most borrowed books
1. Join `Books` (`b`) with `Issues` (`i`) on `book_id`.
2. Group rows by `b.book_id` and `b.title`.
3. Count `i.issue_id` as `borrow_count` and sort descending.

### Q11: Category-wise borrowing (3-table JOIN)
1. Join `Categories` (`c`), `Books` (`b`), and `Issues` (`i`).
2. Group rows by `c.category_id` and `c.category_name`.
3. Count `i.issue_id` as `total_borrows` and sort descending.

### Q12: Books never borrowed
1. Select distinct `book_id` values from `Issues` in a subquery.
2. Select `book_id` and `title` from `Books` where `book_id` is `NOT IN` that subquery.
3. Return the books that have never been issued.

### Q13: Members with above-average borrowing
1. In a derived table (`avg_table`), count issues per member using `LEFT JOIN` and compute the `AVG` of those counts.
2. In the outer query, join `Members` and `Issues` and group by member.
3. Use `HAVING` to keep only members whose count is greater than the average.

### Q14: Overdue books with days late and fine
1. Join `Issues` (`i`), `Members` (`m`), and `Books` (`b`).
2. Filter rows where `i.return_date IS NULL` and `i.due_date < CURDATE()`.
3. Compute `DATEDIFF(CURDATE(), i.due_date)` as `days_late` and multiply by 5 for `fine_rs`.
4. Sort by `days_late` in descending order.

### Q15: Books currently issued
1. Join `Issues` (`i`), `Members` (`m`), and `Books` (`b`).
2. Filter rows where `i.return_date IS NULL`.
3. Display member name, book title, `issue_date`, and `due_date`, sorted by `due_date`.

### Q16: Borrowing history of one member
1. Set `@mid = 1`.
2. Join `Issues` (`i`) with `Books` (`b`) on `book_id`.
3. Filter where `i.member_id = @mid` and sort by `i.issue_date` descending.

### Q17: Books per author
1. `LEFT JOIN` `Authors` (`a`) with `Books` (`b`) on `a.author_id = b.author_id`.
2. Group by `a.author_id` and `a.author_name`.
3. Count `b.book_id` as `total_books` and sort descending.

### Q18: Dashboard totals
1. Run scalar subqueries in one `SELECT` to count total books, total copies, available copies, total members, total issues, and currently issued books.
2. Return all 6 numbers in a single summary row.

### Q19: VIEW for popular books
1. Create view `v_popular_books` joining `Books`, `Authors`, `Categories`, and `LEFT JOIN Issues`.
2. Group by book details and count `i.issue_id` as `borrow_count`, sorted descending.
3. Query `SELECT * FROM v_popular_books` to display the result.

### Q20: Recommendation 1 - similar members
1. Set `@mid = 1`.
2. Self-join `Issues` (`i1` and `i2`) on `book_id` where `i1.member_id = @mid` and `i2.member_id <> @mid` to find members who read the same books.
3. Join `Issues` (`i3`) and `Books` (`b`) to get other books those similar members read.
4. Exclude books already in `Issues` for `@mid` using `NOT IN`, and rank by `COUNT(DISTINCT i2.member_id)` descending.

### Q21: Recommendation 2 - favourite category
1. Set `@mid = 1`.
2. In a subquery, find the `category_id` most frequently borrowed by `@mid`.
3. Find all books in that category that `@mid` has not borrowed yet (`NOT IN`).
4. Count total borrows per book using `LEFT JOIN Issues` and sort by popularity descending.

---

## 4. 10 Viva Questions with Short Answers

1. **Why is `Issues` called a junction table?**
   One member can borrow many books, and one book can be borrowed by many members. `Issues` breaks this many-to-many relationship into two one-to-many relationships.

2. **Why is this database in 3NF?**
   Every column is atomic (1NF), every table has a single-column primary key (2NF), and non-key attributes like `author_name` and `category_name` are stored in their own tables instead of repeating in `Books` (3NF).

3. **Why did you use `START TRANSACTION` and `COMMIT` in Q8?**
   Issuing or returning a book updates two tables (`Issues` and `Books`). Wrapping them in a transaction ensures both changes succeed together or neither is saved.

4. **What does `CHECK (available_copies >= 0)` prevent?**
   It stops `available_copies` from ever becoming negative if someone tries to issue more copies than the library owns.

5. **Why does MySQL require `AS avg_table` in Q13?**
   MySQL requires every derived table (a subquery in the `FROM` clause) to have an alias, otherwise it throws a syntax error.

6. **How does Q14 calculate overdue fines?**
   It filters `return_date IS NULL AND due_date < CURDATE()`, uses `DATEDIFF(CURDATE(), i.due_date)` to get days late, and multiplies by 5.

7. **Why did you use `WHERE book_id IS NOT NULL` inside `NOT IN` in Q12?**
   If a `NOT IN` subquery ever returns a `NULL`, the whole `NOT IN` condition evaluates to unknown and returns zero rows. Filtering `IS NOT NULL` prevents that bug.

8. **What is the difference between `Q20` and `Q21` recommendations?**
   `Q20` recommends books read by other members who share reading history with `@mid`, while `Q21` finds `@mid`'s most-borrowed category and recommends popular unread books from it.

9. **Why did you use `LEFT JOIN` in Q17 and Q19?**
   `LEFT JOIN` keeps authors with zero books (Q17) and books with zero borrows (Q19) instead of hiding them.

10. **Why did you use `SET @mid = 1;` in Q16, Q20, and Q21?**
    It stores the target member ID in a user variable so we can test any member by changing just one number.
