# <font color='#1d4ed8'>Lecture Script: Relational Databases and SELECT Queries (SQLite)</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Open the database and pick columns | Describe how a relational database stores data as tables, rows and a defined schema<br>Write a SELECT query returning named columns from a single table | 30 |
| 2 | Find unique values and filter rows | Retrieve the unique values of a column using DISTINCT<br>Filter rows using comparison operators in a WHERE clause | 25 |
| 3 | Combine conditions correctly | Construct a multi-condition WHERE clause using AND, OR, NOT and parentheses | 25 |
| 4 | Match patterns and sort the list | Filter rows using IN, BETWEEN and LIKE pattern matching<br>Write a query that sorts results on multiple columns with mixed ASC and DESC | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep the setup to about 10 minutes and DISTINCT quick. Spend the time on brackets in Topic 3.
> In Topic 4, let learners type the sorting query themselves.

---

## <font color='blue'>Scenario</font>

You are the new data analyst at a Nykaa-style online beauty store. On your first morning, the team chat looks like this.

> **Marketing lead, 10:02** &nbsp;"Which cities are our orders coming from?"
>
> **Category manager, 10:07** &nbsp;"Show me the orders priced above Rs 2000."
>
> **Marketing lead, 10:15** &nbsp;"We are sending a gift voucher. I need delivered orders from Mumbai or Pune, for Skincare or Makeup, priced Rs 1000 or more, placed in October 2026."
>
> **Marketing lead, 10:16** &nbsp;"Sort it by city, and within each city put the highest price first."

All the orders sit in one table called `orders`.

> <font color="red">**🎯 Instructor Note**</font> Nykaa is only the setting; do not claim it uses this data. The 130 orders and all customers are invented for teaching.
> Share `data/beauty_orders.db` before class (`data/beauty_orders.sql` builds the same table, `data/beauty_orders.csv` is a copy). `price` is rupees per unit.

---

## <font color='blue'>Problem Statement</font>

An analyst wrote a query for the voucher list. It ran with no error and returned a tidy set of rows, so the list went to marketing.

Vouchers then reached people whose orders were cancelled or returned, and people whose orders cost only a few hundred rupees. The store paid for gifts it never meant to give, and the marketing lead stopped trusting the list.

> <font color='purple'>**How do we pull exactly the rows a request asks for, from one table, in a useful order?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The query ran with no error. Does that mean the list is right?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We use **DB Browser for SQLite**, a free desktop program, and write **SQL**, the language used to ask a database questions. Each tool is explained when we first use it.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | DB Browser, `SELECT`, `FROM` | open the data, pick the columns |
| 2 | `DISTINCT`, `WHERE`, `=`, `<>`, `<`, `>`, `<=`, `>=` | list unique values, keep the rows that pass a test |
| 3 | `AND`, `OR`, `NOT`, brackets | combine several tests |
| 4 | `IN`, `BETWEEN`, `LIKE`, `ORDER BY`, `ASC`, `DESC` | match lists, ranges and patterns, then sort |

---

## <font color='blue'>How: Walking Through the Voucher Request</font>

```mermaid
flowchart LR
    A["Topic 1<br>Open and select"] --> B["Topic 2<br>Unique values and filters"]
    B --> C["Topic 3<br>Combine conditions"]
    C --> D["Topic 4<br>Match and sort"]
    D --> E["Closing<br>Voucher list"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Open the Database and Pick Columns</font> `30 min`

> <font color='purple'>**Before we answer any message in the chat, where does the data live and how is it arranged?**</font>

In the Python files session you parsed a CSV file into rows, and every value came back as text. A database also holds rows, but it keeps a fixed description of its columns and lets us ask questions in one short line.

A **relational database** stores data in **tables**.

| Word | Meaning | In our data |
|:--|:--|:--|
| Table | a named grid of data about one kind of thing | `orders` |
| Row | one record | one order |
| Column | one detail, with a name | `city`, `price` |
| Schema | the definition of the tables: names, columns, types and rules | the `CREATE TABLE` text |

**Setting up DB Browser for SQLite** (button and menu names may differ slightly between versions):

1. Install DB Browser for SQLite from `sqlitebrowser.org` and open it.
2. Choose **Open Database** and pick `data/beauty_orders.db`.
3. Open the **Execute SQL** tab. Type a query in the upper box.
4. Run it with the run button or Ctrl+Return (Cmd+Return on a Mac). The rows appear in a grid below, with a message saying how many rows came back.

If you only have the `.sql` file, choose **File**, then **Import**, then **Database from SQL file**.

> <font color="red">**🎯 Instructor Note**</font> Try these clicks on the version installed in class before the lecture. SQLite is the database engine; DB Browser is the window onto it.

### <font color='green'>Example: reading the schema</font>

> <font color='purple'>**Which columns does `orders` have, and what may each one hold?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the table definition comes back as text, with ten columns. Common guess: the orders themselves.

```sql
SELECT sql FROM sqlite_master;
```

**Output**

```
CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city          TEXT NOT NULL,
    category      TEXT NOT NULL,
    product       TEXT NOT NULL,
    price         INTEGER NOT NULL,
    quantity      INTEGER NOT NULL,
    payment_mode  TEXT NOT NULL,
    order_status  TEXT NOT NULL,
    order_date    TEXT NOT NULL
)
```

#### <font color='#c2410c'>Logic Explanation</font>

- `sqlite_master` is a built-in list that SQLite keeps of what is inside the database. Our file holds one table, so one stored definition comes back: the one for `orders`.
- The **Database Structure** tab in DB Browser lists the same table and its columns without any query.
- `INTEGER` means a whole number and `TEXT` means text.
- `PRIMARY KEY` marks `order_id` as the column that identifies each row, so no two orders share an id.
- `NOT NULL` means the column cannot be left without a value.
- SQLite has no separate date type, so `order_date` is text written as year-month-day, for example `2026-10-01`.

> <font color='green'>**Result**</font> The schema is the plan of the table: ten named columns, each with a type and rules. The rows are the data that follows that plan.

> <font color='#b45309'>**Common mistake**</font> Assuming SQLite always rejects a wrong type. In an ordinary SQLite table the declared type is not strictly enforced, so check what you load.

<p align="center"><img src="images/01_table_anatomy.png" alt="The first four rows of the orders table with five of its columns, showing that a row is one order and a column is one detail" width="900"></p>

### <font color='green'>Example: looking at whole rows</font>

> <font color='purple'>**What does one order look like?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: all 130 orders with all ten columns. Ask learners what `*` might stand for.

```sql
SELECT *
FROM orders
ORDER BY order_id;
```

**Output** (first 3 of 130 rows)

```
+----------+---------------+-----------+---------------+----------------+-------+----------+--------------+--------------+------------+
| order_id | customer_name | city      | category      | product        | price | quantity | payment_mode | order_status | order_date |
+----------+---------------+-----------+---------------+----------------+-------+----------+--------------+--------------+------------+
|     1001 | Rahul Reddy   | Chennai   | Makeup        | Matte Lipstick |   499 |        1 | Card         | Delivered    | 2026-09-02 |
|     1002 | Nikhil Nair   | Chennai   | Bath and Body | Lip Balm       |   349 |        1 | UPI          | Delivered    | 2026-09-02 |
|     1003 | Isha Kapoor   | Hyderabad | Bath and Body | Body Lotion    |   699 |        1 | UPI          | Delivered    | 2026-09-03 |
+----------+---------------+-----------+---------------+----------------+-------+----------+--------------+--------------+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `SELECT` says what to show. `*` means every column.
- **Line 2** `FROM` names the table to read.
- **Line 3** `ORDER BY order_id` lists the rows by order id, so everyone's screen matches. The semicolon ends the query.

> <font color='green'>**Result**</font> Each row is one complete order, and the grid holds all 130 of them. Only the top of the grid is shown here.

### <font color='green'>Extending it: only the columns you name</font>

> <font color='purple'>**The courier team needs only the order id, the customer and the city. How do we ask for those?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask learners to write it before you do. Give learners 30 seconds to respond in chat.

```sql
SELECT order_id, customer_name, city
FROM orders
ORDER BY order_id;
```

**Output** (first 5 of 130 rows)

```
+----------+---------------+-----------+
| order_id | customer_name | city      |
+----------+---------------+-----------+
|     1001 | Rahul Reddy   | Chennai   |
|     1002 | Nikhil Nair   | Chennai   |
|     1003 | Isha Kapoor   | Hyderabad |
|     1004 | Farhan Mehta  | Delhi     |
|     1005 | Rahul Khan    | Delhi     |
+----------+---------------+-----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Lists the wanted columns, separated by commas.
- **Lines 2 and 3** Read `orders` and keep the id order.

> <font color='green'>**Result**</font> Only the three named columns come back. The other seven are still in the table.

### <font color='green'>Extending it: you choose the column order</font>

```sql
SELECT product, price, city
FROM orders
ORDER BY order_id;
```

**Output** (first 4 of 130 rows)

```
+----------------+-------+-----------+
| product        | price | city      |
+----------------+-------+-----------+
| Matte Lipstick |   499 | Chennai   |
| Lip Balm       |   349 | Chennai   |
| Body Lotion    |   699 | Hyderabad |
| Moisturiser    |   699 | Delhi     |
+----------------+-------+-----------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- The result follows the order you typed, not the order in the schema.
- `SELECT` only reads. The table is not changed.
- Keywords such as `SELECT` work in any letter case; capitals just make the query easier to read.

> <font color='green'>**Result**</font> We get product, then price, then city, exactly as asked.

### <font color='green'>Extending it: two typing slips</font>

> <font color='purple'>**What happens if a column name is wrong, or a comma is missing?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the wrong name gives an error. The missing comma does not, which is the bigger risk.

```sql
SELECT order_id, cty
FROM orders;
```

**Output**

```
no such column: cty
```

```sql
SELECT customer_name city
FROM orders
ORDER BY order_id;
```

**Output** (first 3 of 130 rows)

```
+-------------+
| city        |
+-------------+
| Rahul Reddy |
| Nikhil Nair |
| Isha Kapoor |
+-------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- There is no column called `cty`, so SQLite stops and names the problem.
- Without the comma, SQLite reads `city` as a new heading for `customer_name`. Names appear under the heading `city`.

> <font color='#b45309'>**Common mistake**</font> A forgotten comma. Count the columns in the result against the columns you wanted.

### <font color='purple'>Quiz 1</font>

**Question:** Which query returns only the product and the price of every order?

**Options:**
- A) `SELECT * FROM orders;`
- B) `SELECT product, price FROM orders;`
- C) `SELECT product price FROM orders;`
- D) `SELECT orders FROM product, price;`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `*` returns all ten columns.
- **B)** Correct: it names both columns, separated by a comma, and reads from `orders`.
- **C)** Wrong: without the comma it returns one column, the products, under the heading `price`.
- **D)** Wrong: the columns belong after `SELECT` and the table after `FROM`.

---

## <font color='blue'>Topic 2: Find Unique Values and Filter Rows</font> `25 min`

> <font color='purple'>**We can show the `city` column, but it repeats 130 times. Which cities are there?**</font>

### <font color='green'>Example: each city once</font>

In the dictionaries session you built a set to remove duplicates. `DISTINCT` does that job inside a query.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: far fewer than 130 rows, each city once. Let learners guess the number.

```sql
SELECT DISTINCT city
FROM orders
ORDER BY city;
```

**Output**

```
+-----------+
| city      |
+-----------+
| Bengaluru |
| Chennai   |
| Delhi     |
| Hyderabad |
| Indore    |
| Jaipur    |
| Kolkata   |
| Mumbai    |
| Pune      |
+-----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `DISTINCT` removes repeated values from the result.
- **Line 3** `ORDER BY city` lists them from A to Z.

> <font color='green'>**Result**</font> Orders come from 9 cities. That answers the first message in the chat.

### <font color='green'>Extending it: unique pairs</font>

> <font color='purple'>**What does `DISTINCT` do with two columns?**</font>

```sql
SELECT DISTINCT payment_mode, order_status
FROM orders
ORDER BY payment_mode, order_status;
```

**Output**

```
+------------------+--------------+
| payment_mode     | order_status |
+------------------+--------------+
| Card             | Cancelled    |
| Card             | Delivered    |
| Card             | Returned     |
| Card             | Shipped      |
| Cash on Delivery | Cancelled    |
| Cash on Delivery | Delivered    |
| Cash on Delivery | Returned     |
| Cash on Delivery | Shipped      |
| UPI              | Cancelled    |
| UPI              | Delivered    |
| UPI              | Returned     |
| UPI              | Shipped      |
+------------------+--------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `DISTINCT` applies to the whole row of the result, so here it removes repeated **pairs**.
- `Card` appears four times because it occurs with four different statuses.

> <font color='green'>**Result**</font> There are 12 different pairs of payment mode and status in the data.

### <font color='green'>Example: orders above Rs 2000</font>

> <font color='purple'>**How do we keep only the rows the category manager asked for?**</font>

`WHERE` tests every row and keeps it only when the condition is true. You met comparisons in Python. Equal is a single `=` here, and not equal is usually written `<>`.

| Meaning | SQL |
|:--|:--|
| equal to | `=` (a single sign) |
| not equal to | `<>` or `!=` |
| less than, greater than | `<`, `>` |
| at most, at least | `<=`, `>=` |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: only a handful of rows, mostly costly perfumes and creams. Ask whether a price of exactly 2000 would appear.

```sql
SELECT order_id, product, price
FROM orders
WHERE price > 2000
ORDER BY order_id;
```

**Output**

```
+----------+-------------+-------+
| order_id | product     | price |
+----------+-------------+-------+
|     1057 | Perfume     |  2899 |
|     1064 | Perfume     |  2499 |
|     1071 | Perfume     |  4999 |
|     1078 | Night Cream |  2049 |
|     1108 | Night Cream |  2149 |
+----------+-------------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `WHERE price > 2000` keeps a row only when its price is more than 2000. It comes after `FROM` and before `ORDER BY`.

> <font color='green'>**Result**</font> Five orders are priced above Rs 2000. The highest is order 1071 at Rs 4999.

<p align="center"><img src="images/02_price_filter.png" alt="Dot plot of the unit price of all 130 orders, with five dots above the Rs 2000 line and three dots at exactly Rs 1000 highlighted" width="900"></p>

### <font color='green'>Extending it: the value on the boundary</font>

> <font color='purple'>**Does "Rs 1000 or more" mean `>` or `>=`?**</font>

```sql
SELECT order_id, product, price
FROM orders
WHERE price = 1000
ORDER BY order_id;
```

**Output**

```
+----------+-------------+-------+
| order_id | product     | price |
+----------+-------------+-------+
|     1012 | Face Serum  |  1000 |
|     1047 | Foundation  |  1000 |
|     1083 | Night Cream |  1000 |
+----------+-------------+-------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- Three orders cost exactly Rs 1000.
- `price > 1000` would leave all three out. `price >= 1000` keeps them.

> <font color='green'>**Result**</font> "Or more" is `>=`. Read the words of the request before choosing the sign.

### <font color='green'>Extending it: comparing text and dates</font>

> <font color='purple'>**Can we compare text, and does the capital letter matter?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: no rows, because `=` treats `pune` and `Pune` as different.

```sql
SELECT order_id, city
FROM orders
WHERE city = 'pune'
ORDER BY order_id;
```

**Output**

```
+----------+------+
| order_id | city |
+----------+------+
```

```sql
SELECT order_id, order_date
FROM orders
WHERE order_date < '2026-09-04'
ORDER BY order_id;
```

**Output**

```
+----------+------------+
| order_id | order_date |
+----------+------------+
|     1001 | 2026-09-02 |
|     1002 | 2026-09-02 |
|     1003 | 2026-09-03 |
|     1004 | 2026-09-03 |
|     1005 | 2026-09-03 |
|     1006 | 2026-09-03 |
|     1007 | 2026-09-03 |
+----------+------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- Text goes in single quotes, and `=` is case-sensitive here: the stored value is `Pune`.
- Dates written as year-month-day compare correctly as text, so `<` means "earlier than".

> <font color='#b45309'>**Common mistake**</font> Reading an empty grid as "there are no such orders". Check the spelling and capitals first.

### <font color='purple'>Quiz 2</font>

**Question:** Three orders cost 999, 1000 and 1001. Which condition keeps the orders costing 1000 and 1001, but not 999?

**Options:**
- A) `WHERE price > 1000`
- B) `WHERE price = 1000`
- C) `WHERE price < 1000`
- D) `WHERE price >= 1000`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: it drops the order costing exactly 1000.
- **B)** Wrong: it keeps only the order costing 1000.
- **C)** Wrong: it keeps only the order costing 999.
- **D)** Correct: `>=` includes 1000 and everything above it.

---

## <font color='blue'>Topic 3: Combine Conditions Correctly</font> `25 min`

> <font color='purple'>**One test is not enough for the voucher request. How do we join several tests?**</font>

You used `and`, `or` and `not` in Python. SQL has the same three ideas.

| Operator | A row is kept when |
|:--|:--|
| `A AND B` | both are true |
| `A OR B` | at least one is true |
| `NOT A` | `A` is false |

### <font color='green'>Example: two tests with AND</font>

> <font color='purple'>**Which Makeup orders came from Pune?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: only rows where both columns match. Every extra `AND` can only keep the same rows or fewer.

```sql
SELECT order_id, city, product, price
FROM orders
WHERE city = 'Pune' AND category = 'Makeup'
ORDER BY order_id;
```

**Output**

```
+----------+------+-----------------+-------+
| order_id | city | product         | price |
+----------+------+-----------------+-------+
|     1013 | Pune | Kajal           |   249 |
|     1020 | Pune | Kajal           |   299 |
|     1038 | Pune | Liquid Lipstick |  1099 |
|     1041 | Pune | Foundation      |  1599 |
|     1051 | Pune | Liquid Lipstick |  1299 |
|     1065 | Pune | Compact Powder  |   899 |
+----------+------+-----------------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Both tests must be true for the same row: the city is Pune and the category is Makeup.

> <font color='green'>**Result**</font> Six orders pass both tests.

### <font color='green'>Extending it: either city with OR</font>

```sql
SELECT order_id, city, product
FROM orders
WHERE city = 'Jaipur' OR city = 'Indore'
ORDER BY order_id;
```

**Output**

```
+----------+--------+----------------+
| order_id | city   | product        |
+----------+--------+----------------+
|     1007 | Jaipur | Kajal          |
|     1023 | Jaipur | Lip Balm       |
|     1028 | Jaipur | Hair Serum     |
|     1064 | Indore | Perfume        |
|     1067 | Jaipur | Conditioner    |
|     1098 | Jaipur | Night Cream    |
|     1107 | Jaipur | Compact Powder |
|     1109 | Jaipur | Compact Powder |
+----------+--------+----------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- A row needs only one of the two cities.
- Write the column in both tests. `city = 'Jaipur' OR 'Indore'` does not mean "either city".

> <font color='green'>**Result**</font> Eight orders come from Jaipur or Indore, and only one of them from Indore.

### <font color='green'>Extending it: AND with OR, no brackets</font>

> <font color='purple'>**We want delivered orders from Mumbai or Pune, priced Rs 1000 or more. What does this query return?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask: "Will a cancelled order appear?" Give learners 30 seconds to respond in chat. Expected: yes, from Mumbai.

```sql
SELECT order_id, city, price, order_status
FROM orders
WHERE city = 'Mumbai' OR city = 'Pune'
  AND order_status = 'Delivered' AND price >= 1000
ORDER BY order_id;
```

**Output**

```
+----------+--------+-------+--------------+
| order_id | city   | price | order_status |
+----------+--------+-------+--------------+
|     1009 | Mumbai |   399 | Delivered    |
|     1038 | Pune   |  1099 | Delivered    |
|     1039 | Mumbai |   399 | Delivered    |
|     1041 | Pune   |  1599 | Delivered    |
|     1042 | Pune   |  1299 | Delivered    |
|     1047 | Mumbai |  1000 | Delivered    |
|     1048 | Mumbai |   799 | Delivered    |
|     1051 | Pune   |  1299 | Delivered    |
|     1052 | Mumbai |   399 | Delivered    |
|     1053 | Mumbai |   699 | Delivered    |
|     1054 | Mumbai |   599 | Delivered    |
|     1058 | Mumbai |   499 | Delivered    |
|     1059 | Mumbai |  1199 | Cancelled    |
|     1085 | Mumbai |   299 | Returned     |
|     1091 | Mumbai |  1799 | Delivered    |
|     1092 | Mumbai |  1499 | Delivered    |
|     1103 | Mumbai |   249 | Delivered    |
|     1108 | Mumbai |  2149 | Delivered    |
|     1115 | Mumbai |   649 | Cancelled    |
+----------+--------+-------+--------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- SQL applies `AND` before `OR`, just as Python does.
- So the query reads as: city is Mumbai, **or** (city is Pune and delivered and price at least 1000).
- Every Mumbai order passes, whatever its status or price. Order 1059 is cancelled and order 1103 costs Rs 249.

> <font color='green'>**Result**</font> 19 rows come back, with no error message, and many of them break the request.

### <font color='green'>Extending it: brackets fix it</font>

$$\boxed{\text{(city test OR city test) AND status test AND price test}}$$

```sql
SELECT order_id, city, price, order_status
FROM orders
WHERE (city = 'Mumbai' OR city = 'Pune')
  AND order_status = 'Delivered' AND price >= 1000
ORDER BY order_id;
```

**Output**

```
+----------+--------+-------+--------------+
| order_id | city   | price | order_status |
+----------+--------+-------+--------------+
|     1038 | Pune   |  1099 | Delivered    |
|     1041 | Pune   |  1599 | Delivered    |
|     1042 | Pune   |  1299 | Delivered    |
|     1047 | Mumbai |  1000 | Delivered    |
|     1051 | Pune   |  1299 | Delivered    |
|     1091 | Mumbai |  1799 | Delivered    |
|     1092 | Mumbai |  1499 | Delivered    |
|     1108 | Mumbai |  2149 | Delivered    |
+----------+--------+-------+--------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** The brackets are worked out first: the city must be Mumbai or Pune.
- **Line 4** The status and price tests now apply to both cities.

<p align="center"><img src="images/03_brackets.png" alt="Bar chart: without brackets 19 rows are returned, 8 that fit the request and 11 that do not; with brackets only the 8 that fit" width="900"></p>

> <font color='green'>**Result**</font> Only 8 rows remain, and all are delivered, Rs 1000 or more, from Mumbai or Pune. Use brackets whenever `AND` and `OR` appear together.

### <font color='green'>Extending it: leaving rows out with NOT</font>

> <font color='purple'>**Which Fragrance orders are not yet marked Delivered?**</font>

```sql
SELECT order_id, product, order_status
FROM orders
WHERE category = 'Fragrance' AND NOT order_status = 'Delivered'
ORDER BY order_id;
```

**Output**

```
+----------+-----------+--------------+
| order_id | product   | order_status |
+----------+-----------+--------------+
|     1057 | Perfume   | Shipped      |
|     1125 | Body Mist | Shipped      |
+----------+-----------+--------------+
```

```sql
SELECT order_id, city, price
FROM orders
WHERE price > 1500
  AND NOT (city = 'Delhi' OR city = 'Bengaluru')
ORDER BY order_id;
```

**Output**

```
+----------+-----------+-------+
| order_id | city      | price |
+----------+-----------+-------+
|     1017 | Kolkata   |  1549 |
|     1041 | Pune      |  1599 |
|     1064 | Indore    |  2499 |
|     1071 | Hyderabad |  4999 |
|     1078 | Hyderabad |  2049 |
|     1091 | Mumbai    |  1799 |
|     1099 | Kolkata   |  1749 |
|     1108 | Mumbai    |  2149 |
+----------+-----------+-------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `NOT` flips the test that follows it.
- With brackets, `NOT` flips the whole group: the city is neither Delhi nor Bengaluru.

> <font color='green'>**Result**</font> Two Fragrance orders are still shipped, and 8 orders above Rs 1500 come from outside Delhi and Bengaluru.

### <font color='purple'>Quiz 3</font>

**Question:** You want Makeup orders from Delhi or Pune. Which clause is correct?

**Options:**
- A) `WHERE (city = 'Delhi' OR city = 'Pune') AND category = 'Makeup'`
- B) `WHERE city = 'Delhi' OR city = 'Pune' AND category = 'Makeup'`
- C) `WHERE city = 'Delhi' AND city = 'Pune' AND category = 'Makeup'`
- D) `WHERE city = 'Delhi' OR (city = 'Pune' AND category = 'Makeup')`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: the brackets choose the city first, and `Makeup` applies to both.
- **B)** Wrong: `AND` is applied first, so every Delhi order passes, whatever its category.
- **C)** Wrong: one row cannot have two cities, so nothing is returned.
- **D)** Wrong: it means the same as B and lets in every Delhi order.

---

## <font color='blue'>Topic 4: Match Patterns and Sort the List</font> `25 min`

> <font color='purple'>**Long chains of `OR` and pairs of `>=` and `<=` are easy to get wrong. Is there a shorter way, and how do we sort the result?**</font>

### <font color='green'>Example: a list of values with IN</font>

> <font color='purple'>**Which Jaipur or Indore orders cost Rs 500 or more?**</font>

You tested membership with `in` in Python. SQL's `IN` checks a value against a list in brackets.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the same two cities as the earlier `OR` query, now with a price test added.

```sql
SELECT order_id, city, product, price
FROM orders
WHERE city IN ('Jaipur', 'Indore') AND price >= 500
ORDER BY order_id;
```

**Output**

```
+----------+--------+----------------+-------+
| order_id | city   | product        | price |
+----------+--------+----------------+-------+
|     1064 | Indore | Perfume        |  2499 |
|     1098 | Jaipur | Night Cream    |  1049 |
|     1109 | Jaipur | Compact Powder |  1049 |
+----------+--------+----------------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `IN (...)` is true when the city equals any value in the list. `NOT IN` keeps the others.

> <font color='green'>**Result**</font> Three orders pass. `IN` replaces a chain of `OR` tests on one column.

### <font color='green'>Extending it: a range with BETWEEN</font>

$$\boxed{x \text{ BETWEEN } a \text{ AND } b \iff a \le x \le b}$$

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: both 999 and 1000 appear, because both ends are included.

```sql
SELECT order_id, product, price
FROM orders
WHERE price BETWEEN 999 AND 1000
ORDER BY order_id;
```

**Output**

```
+----------+----------------+-------+
| order_id | product        | price |
+----------+----------------+-------+
|     1012 | Face Serum     |  1000 |
|     1016 | Compact Powder |   999 |
|     1047 | Foundation     |  1000 |
|     1083 | Night Cream    |  1000 |
+----------+----------------+-------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `BETWEEN` includes both ends.
- Write the smaller value first. `BETWEEN 1000 AND 999` returns nothing.

> <font color='green'>**Result**</font> Four orders fall in the range, including both end values.

### <font color='green'>Extending it: a date range</font>

> <font color='purple'>**Which Pune orders were placed in October 2026?**</font>

```sql
SELECT order_id, order_date, product
FROM orders
WHERE city = 'Pune'
  AND order_date BETWEEN '2026-10-01' AND '2026-10-31'
ORDER BY order_id;
```

**Output**

```
+----------+------------+-----------------+
| order_id | order_date | product         |
+----------+------------+-----------------+
|     1042 | 2026-10-01 | Face Serum      |
|     1049 | 2026-10-06 | Lip Balm        |
|     1051 | 2026-10-06 | Liquid Lipstick |
|     1062 | 2026-10-11 | Face Serum      |
|     1065 | 2026-10-12 | Compact Powder  |
|     1076 | 2026-10-22 | Sunscreen       |
|     1077 | 2026-10-22 | Face Wash       |
|     1086 | 2026-10-28 | Face Wash       |
|     1088 | 2026-10-29 | Moisturiser     |
+----------+------------+-----------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** Keeps dates from 1 October to 31 October, both included. The `AND` inside `BETWEEN` belongs to the range.

<p align="center"><img src="images/04_october_window.png" alt="Timeline of Pune orders by date, with the nine orders from 1 to 31 October 2026 highlighted inside a shaded window" width="900"></p>

> <font color='green'>**Result**</font> Nine Pune orders fall in October. The order of 30 September stays out.

### <font color='green'>Extending it: patterns with LIKE</font>

> <font color='purple'>**How do we find products when we know only part of the name?**</font>

| Sign | Stands for |
|:--|:--|
| `%` | any run of characters, including none |
| `_` | exactly one character |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask which products `'%Lipstick'` and `'Lip%'` will find. Expected: the two lipsticks, then only Lip Balm.

```sql
SELECT DISTINCT product
FROM orders
WHERE product LIKE '%Lipstick'
ORDER BY product;
```

**Output**

```
+-----------------+
| product         |
+-----------------+
| Liquid Lipstick |
| Matte Lipstick  |
+-----------------+
```

```sql
SELECT DISTINCT product
FROM orders
WHERE product LIKE 'Lip%'
ORDER BY product;
```

**Output**

```
+----------+
| product  |
+----------+
| Lip Balm |
+----------+
```

```sql
SELECT DISTINCT city
FROM orders
WHERE city LIKE '_u%'
ORDER BY city;
```

**Output**

```
+--------+
| city   |
+--------+
| Mumbai |
| Pune   |
+--------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `'%Lipstick'` means "ends with Lipstick" and `'Lip%'` means "starts with Lip".
- `'_u%'` means any one character, then `u`, then anything: the second letter is `u`.
- By default, SQLite's `LIKE` ignores the case of English letters, so `LIKE 'pune'` finds `Pune` although `= 'pune'` did not. Other databases may differ.

> <font color='green'>**Result**</font> Where the `%` sits decides what matches.

### <font color='green'>Example: sorting on two columns</font>

> <font color='purple'>**How do we group Jaipur orders by category and put the costliest first inside each?**</font>

In the lists session you used `sorted` with the reverse flag. Since Topic 1 we have sorted on one column with `ORDER BY`; it can take several columns, each with a direction. `ASC` is smallest or A first (the default), `DESC` is largest or Z first.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: categories A to Z; prices fall inside each category, then start again in the next.

```sql
SELECT order_id, category, price
FROM orders
WHERE city = 'Jaipur'
ORDER BY category ASC, price DESC, order_id;
```

**Output**

```
+----------+---------------+-------+
| order_id | category      | price |
+----------+---------------+-------+
|     1023 | Bath and Body |   349 |
|     1028 | Haircare      |   499 |
|     1067 | Haircare      |   499 |
|     1109 | Makeup        |  1049 |
|     1107 | Makeup        |   499 |
|     1007 | Makeup        |   199 |
|     1098 | Skincare      |  1049 |
+----------+---------------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** Sorts by `category` first. `price DESC` only decides between rows of the same category.
- **Line 4** `order_id` settles ties: orders 1028 and 1067 are both Haircare at Rs 499.

> <font color='green'>**Result**</font> Each sort column has its own direction. Without a last tie-breaker, rows that tie may come back in any order.

> <font color='#b45309'>**Common mistake**</font> Writing `ORDER BY category, price DESC` and expecting both to descend. `DESC` applies only to the column just before it.

### <font color='purple'>Quiz 4</font>

**Question:** You want products ending in `Serum`, priced from 500 to 900, costliest first. Which query is right?

**Options:**
- A) `SELECT product, price FROM orders WHERE product LIKE 'Serum%' AND price BETWEEN 500 AND 900 ORDER BY price DESC;`
- B) `SELECT product, price FROM orders WHERE product = '%Serum' AND price BETWEEN 500 AND 900 ORDER BY price DESC;`
- C) `SELECT product, price FROM orders WHERE product LIKE '%Serum' AND price BETWEEN 500 AND 900 ORDER BY price DESC;`
- D) `SELECT product, price FROM orders WHERE product LIKE '%Serum' AND price BETWEEN 900 AND 500 ORDER BY price DESC;`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `'Serum%'` finds names that start with Serum.
- **B)** Wrong: with `=`, the `%` is an ordinary character, so no product matches.
- **C)** Correct: the pattern, the range and the direction all fit the request.
- **D)** Wrong: the larger value is written first, so the range is empty.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the voucher request from the chat. We build one query and use each topic once.

> <font color='purple'>**1. Which columns, from which table?**</font>

`order_id`, `customer_name`, `city`, `product` and `price`, from `orders` (Topic 1).

> <font color='purple'>**2. Which tests must every row pass?**</font>

Delivered, price at least 1000 (Topic 2), and Mumbai or Pune, Skincare or Makeup, inside October. All are joined by `AND` (Topic 3), with `IN` for each "or" (Topic 4), so no `OR` can slip out.

> <font color='purple'>**3. In what order?**</font>

City A to Z, then price high to low, then order id (Topic 4).

```sql
SELECT order_id, customer_name, city, product, price
FROM orders
WHERE order_status = 'Delivered'
  AND city IN ('Mumbai', 'Pune')
  AND category IN ('Skincare', 'Makeup')
  AND price >= 1000
  AND order_date BETWEEN '2026-10-01' AND '2026-10-31'
ORDER BY city ASC, price DESC, order_id;
```

**Output**

```
+----------+---------------+--------+-----------------+-------+
| order_id | customer_name | city   | product         | price |
+----------+---------------+--------+-----------------+-------+
|     1091 | Gaurav Bose   | Mumbai | Foundation      |  1799 |
|     1047 | Divya Khan    | Mumbai | Foundation      |  1000 |
|     1042 | Isha Reddy    | Pune   | Face Serum      |  1299 |
|     1051 | Zoya Kapoor   | Pune   | Liquid Lipstick |  1299 |
+----------+---------------+--------+-----------------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Name the columns and the table (Topic 1).
- **Line 3** Keeps delivered orders (Topic 2).
- **Lines 4 and 5** `IN` gives each "or" its own complete test (Topic 4).
- **Line 6** Keeps Rs 1000 or more (Topic 2).
- **Line 7** Keeps October (Topic 4).
- **Line 8** Sorts on three columns with mixed directions (Topic 4).

<p align="center"><img src="images/05_voucher_list.png" alt="Bar chart of the four voucher orders in list order: Mumbai Rs 1799 and Rs 1000, then Pune Rs 1299 and Rs 1299" width="900"></p>

### <font color='green'>Outcome</font>

A first draft that joined the cities and categories with `OR`, without brackets, looks like this.

```text
WHERE city = 'Mumbai' OR city = 'Pune' AND order_status = 'Delivered'
  AND category IN ('Skincare', 'Makeup') AND price >= 1000
  AND order_date BETWEEN '2026-10-01' AND '2026-10-31'
```

| | Draft without brackets | Final query |
|:--|:-:|:-:|
| Rows returned | 17 | 4 |
| Cancelled or returned orders inside | Yes | No |
| Price below Rs 1000 inside | Yes | No |
| Orders outside October inside | Yes | No |

> <font color='green'>**Therefore,**</font> the voucher goes to the 4 orders in the final list. We pull exactly the right rows by naming the columns, writing each condition from the words of the request, grouping every "or", and sorting with a tie-breaker.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: no error did not mean a right list. The draft ran cleanly and returned 17 rows instead of 4.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Tables, rows and schema | A table holds rows of records; the schema names the columns, their types and rules |
| SELECT named columns | `SELECT col1, col2 FROM table;` and remember the commas |
| DISTINCT | Removes repeated rows from the result, so one column gives its unique values |
| WHERE with comparisons | Keeps rows that pass a test; "or more" is `>=`; text goes in single quotes |
| AND, OR, NOT and brackets | `AND` is applied before `OR`; bracket the `OR` group |
| IN, BETWEEN, LIKE | A list, a range with both ends included, and a pattern with `%` and `_` |
| ORDER BY | Several columns, each with `ASC` or `DESC`; add a tie-breaker |
| **Practical value** | You can answer a team's data request yourself and check that the list matches it before anyone acts on it |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
