# <font color='#1d4ed8'>Lecture Script: Joins: Combining Multiple Tables (SQLite)</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Match two tables on a key | Join two tables on a matching key using INNER JOIN | 22 |
| 2 | Keep the rows that do not match | Compare INNER, LEFT, RIGHT and FULL OUTER joins by which unmatched rows survive<br>Retrieve rows present in one table but absent from another using LEFT JOIN | 33 |
| 3 | Count the rows and add a third table | Predict the row count of a join when the key repeats on one side<br>Write a query joining three tables through a shared key | 27 |
| 4 | Pick the join and read the schema | Select the join type for a stated reporting requirement, justifying by which rows must survive<br>Analyze a schema diagram for the tables, join keys and columns a question needs | 25 |
| — | Closing: Outcome & Summary | | 13 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep the first INNER JOIN to about 10 minutes. Spend the time on unmatched rows in Topic 2 and on row counts in Topic 3.
> Let learners type each query; the NULL rows are the learning moment.

---

## <font color='blue'>Scenario</font>

A Myntra-style fashion app keeps its data in three tables. Three teams ask for three different reports from the same tables.

| Team | What they ask | Rows they need to see |
|:--|:--|:--|
| Marketing | Which customers have never ordered? | Customers with no order |
| Finance | What is the revenue of every order? | Every order, even a messy one |
| Support | Which orders are fully valid? | Only orders with a known customer and product |

> <font color="red">**🎯 Instructor Note**</font> Myntra is only the setting; do not claim it uses this data. The 40 customers, 18 products and 120 orders are invented for teaching.
> Share `data/fashion_orders.db` before class (`data/fashion_orders.sql` builds the same tables, the CSV files are copies).

---

## <font color='blue'>Problem Statement</font>

An analyst was asked, "Which customers have never ordered?" She joined the customers table to the orders table and filtered for customers with no order. The query ran with no error and returned nothing.

She told marketing that every customer had ordered, so no first-order offer was sent. In the data, 13 customers had never ordered. In the revenue report, 4 orders had quietly disappeared as well.

> <font color='purple'>**How do we combine tables so that the rows a report needs are not lost?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The orders table has 120 rows. We link each order to its product. How many rows come back: 118, 120 or 131?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We stay in **DB Browser for SQLite** and write **SQL**, as in the last sessions. Each new clause is explained when we first use it.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `INNER JOIN ... ON`, `table.column` | match rows from two tables on a shared key |
| 2 | `LEFT`, `RIGHT`, `FULL OUTER JOIN`, `IS NULL` | keep unmatched rows and find them |
| 3 | `COUNT(*)`, a second `JOIN` | check how many rows a join returns, add a third table |
| 4 | schema diagram, `GROUP BY` | choose the join and read the diagram before writing |

---

## <font color='blue'>How: Walking Through the Three Reports</font>

```mermaid
flowchart LR
    A["Topic 1<br>Match on a key"] --> B["Topic 2<br>Unmatched rows"]
    B --> C["Topic 3<br>Row counts and 3 tables"]
    C --> D["Topic 4<br>Pick the join, read the schema"]
    D --> E["Closing<br>Right rows in each report"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Match Two Tables on a Key</font> `22 min`

> <font color='purple'>**An order row holds a customer number, but not the customer's name. How do we put the name next to the order?**</font>

Last session you summarised rows with `GROUP BY`. Before that you used `SELECT`, `WHERE`, aliases and `IS NULL` on one table. Today the answer needs two tables at once.

Open `data/fashion_orders.db` in DB Browser and go to the **Execute SQL** tab. Look at the first rows of each table.

```sql
SELECT * FROM customers ORDER BY customer_id LIMIT 3;
```

**Output**

```
+-------------+-------------+-----------+
| customer_id | name        | city      |
+-------------+-------------+-----------+
|           1 | Aarav Mehta | Bengaluru |
|           2 | Diya Nair   | Bengaluru |
|           3 | Kabir Singh | Bengaluru |
+-------------+-------------+-----------+
```

```sql
SELECT * FROM orders ORDER BY order_id LIMIT 3;
```

**Output**

```
+----------+-------------+------------+----------+------------+
| order_id | customer_id | product_id | quantity | order_date |
+----------+-------------+------------+----------+------------+
|     5001 |           2 |        106 |        3 | 2026-11-01 |
|     5002 |           7 |        109 |        3 | 2026-11-01 |
|     5003 |           6 |        107 |        3 | 2026-11-01 |
+----------+-------------+------------+----------+------------+
```

| Table | Rows | What it holds |
|:--|:-:|:--|
| `customers` | 40 | one row per customer: `customer_id`, `name`, `city` |
| `products` | 18 | one row per product: `product_id`, `product_name`, `category`, `price` |
| `orders` | 120 | one row per order: `order_id`, `customer_id`, `product_id`, `quantity`, `order_date` |

A **key** is a column whose values link rows across tables. `customer_id` identifies each row in `customers`. The same number sits in `orders.customer_id`, so it links an order to its customer. `table.column` names a column in one table, such as `c.customer_id`.

### <font color='green'>Example: show the customer name next to each order</font>

> <font color='purple'>**Who placed orders 5001 to 5005, and from which city?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: five rows, one per order, each with a name and a city. Common guess: the join returns every customer, whether or not they ordered.

```sql
SELECT c.name, c.city, o.order_id, o.product_id
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id <= 5005
ORDER BY o.order_id;
```

**Output**

```
+--------------+-----------+----------+------------+
| name         | city      | order_id | product_id |
+--------------+-----------+----------+------------+
| Diya Nair    | Bengaluru |     5001 |        106 |
| Vivaan Shah  | Chennai   |     5002 |        109 |
| Ishita Das   | Chennai   |     5003 |        107 |
| Ishaan Dutta | Hyderabad |     5004 |        104 |
| Arjun Reddy  | Delhi     |     5005 |        108 |
+--------------+-----------+----------+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **FROM customers c** starts from the customers table and gives it the short name `c`.
- **INNER JOIN orders o** brings in the orders table, short name `o`.
- **ON c.customer_id = o.customer_id** says which rows go together: the same customer number in both tables.
- **WHERE o.order_id <= 5005** keeps five orders so the output stays short.

> <font color='green'>**Result**</font> INNER JOIN returns a row only when the key matches in both tables, so each order now carries its customer's name and city.

### <font color='green'>Extending it: two tables, one column name</font>

> <font color='purple'>**Both tables have `customer_id`. What happens if we write it without saying which table?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction first. Expected: an error, because SQLite cannot tell which `customer_id` is meant.

```sql
SELECT customer_id, name, order_id
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id;
```

**Output**

```
ambiguous column name: customer_id
```

> <font color='green'>**Result**</font> A column that exists in both tables must be written as `table.column`, for example `c.customer_id`.

### <font color='green'>Extending it: what the ON line really does</font>

> <font color='purple'>**customers has 40 rows and orders has 120. What if we leave out the ON line?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: 4800 rows, because 40 times 120 is 4800. SQLite runs this without an error, so the mistake is easy to miss.

```sql
SELECT COUNT(*) AS rows_returned
FROM customers c
JOIN orders o;
```

**Output**

```
+---------------+
| rows_returned |
+---------------+
|          4800 |
+---------------+
```

> <font color='green'>**Result**</font> Without a key to match on, every customer pairs with every order: $40 \times 120 = 4800$ rows. The ON line is what keeps only the true pairs.

> <font color='#b45309'>**Common mistake**</font> Joining on the wrong columns, such as `c.customer_id = o.order_id`, also runs, but it returns 0 rows here because the numbers mean different things. Always match the key to the column that holds the same meaning.

### <font color='green'>Extending it: join, then filter</font>

> <font color='purple'>**Which orders came from customers in Pune?**</font>

```sql
SELECT c.name, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
WHERE c.city = 'Pune'
ORDER BY o.order_id
LIMIT 4;
```

**Output**

```
+-------------+----------+------------+
| name        | order_id | order_date |
+-------------+----------+------------+
| Nisha Menon |     5031 | 2026-11-15 |
| Meera Iyer  |     5039 | 2026-11-19 |
| Meera Iyer  |     5044 | 2026-11-20 |
| Meera Iyer  |     5050 | 2026-11-22 |
+-------------+----------+------------+
```

> <font color='green'>**Result**</font> We can filter on a column from either table. Meera Iyer appears three times in these four rows because she placed three of these Pune orders.

The diagram shows the keys we match on. **PK** (primary key) marks the column that identifies each row of its own table. **FK** (foreign key) marks a column that points to a key in another table.

<p align="center"><img src="images/01_schema.png" alt="Schema diagram: customers linked to orders by customer_id, and orders linked to products by product_id" width="900"></p>

### <font color='purple'>Quiz 1</font>

**Question:** Which line correctly joins `customers` (alias `c`) and `orders` (alias `o`) on their matching key?

**Options:**
- A) `ON c.city = o.order_date`
- B) `ON c.customer_id = o.order_id`
- C) `ON c.customer_id = o.customer_id`
- D) `ON customer_id = customer_id`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong. City and order date do not hold the same meaning, so no rows would pair up correctly.
- **B)** Wrong. `order_id` identifies an order, not a customer. It runs, but compares unrelated numbers and returns 0 rows here.
- **C)** Correct. Both columns hold the customer number, and `table.column` makes each one clear.
- **D)** Wrong. The name exists in both tables, so SQLite reports an ambiguous column name.

---

## <font color='blue'>Topic 2: Keep the Rows That Do Not Match</font> `33 min`

> <font color='purple'>**An INNER JOIN drops rows with no match. What if the unmatched rows are the ones we need?**</font>

The Problem Statement asked about customers with no orders. INNER JOIN cannot show them. A **LEFT JOIN** keeps every row of the left table (the one after `FROM`) and fills the right side with `NULL` when nothing matches.

### <font color='green'>Example: keep a customer who has no order</font>

> <font color='purple'>**Customer 4 has orders and customer 5 has none. What does each look like in a LEFT JOIN?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: customer 4 on two rows, customer 5 on one row with NULL in `order_id`. Common guess: customer 5 disappears, as in an INNER JOIN.

```sql
SELECT c.customer_id, c.name, o.order_id
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE c.customer_id IN (4, 5)
ORDER BY c.customer_id, o.order_id;
```

**Output**

```
+-------------+-------------+----------+
| customer_id | name        | order_id |
+-------------+-------------+----------+
|           4 | Ananya Rao  |     5006 |
|           4 | Ananya Rao  |     5012 |
|           5 | Rohan Gupta |     NULL |
+-------------+-------------+----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **LEFT JOIN orders o** keeps every customer, whether or not an order matches.
- **ON c.customer_id = o.customer_id** is the same key as before.
- **WHERE c.customer_id IN (4, 5)** picks two customers to compare.

> <font color='green'>**Result**</font> Rohan Gupta (customer 5) survives with `NULL` in the order column. A matched customer repeats once per order.

### <font color='green'>Extending it: RIGHT JOIN keeps the right table</font>

> <font color='purple'>**Which orders have a customer number that is not in the customers table?**</font>

> <font color="red">**🎯 Instructor Note**</font> RIGHT and FULL joins need SQLite 3.39 or newer; run `SELECT sqlite_version();` to check.
> Older versions reject both with an error, usually "RIGHT and FULL OUTER JOINs are not currently supported".

```sql
SELECT o.order_id, o.customer_id, c.name
FROM customers c
RIGHT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IN (5010, 5011)
ORDER BY o.order_id;
```

**Output**

```
+----------+-------------+-------------+
| order_id | customer_id | name        |
+----------+-------------+-------------+
|     5010 |           3 | Kabir Singh |
|     5011 |          99 | NULL        |
+----------+-------------+-------------+
```

> <font color='green'>**Result**</font> A **RIGHT JOIN** keeps every row of the right table (`orders`). Order 5011 has customer number 99, which is not in `customers`, so its name is `NULL`.

### <font color='green'>Extending it: count what each join keeps</font>

> <font color='purple'>**Run all four joins on the same two tables. How many rows does each return?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a guess: which join returns the most rows? Expected: FULL OUTER, with 133. `UNION ALL` only stacks the four small results.
> On SQLite older than 3.39 the whole query fails: run only the INNER and LEFT parts and show the chart for the other two.

```sql
SELECT 'INNER' AS join_type, COUNT(*) AS rows_returned
FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id
UNION ALL
SELECT 'LEFT', COUNT(*) FROM customers c LEFT JOIN orders o ON c.customer_id=o.customer_id
UNION ALL
SELECT 'RIGHT', COUNT(*) FROM customers c RIGHT JOIN orders o ON c.customer_id=o.customer_id
UNION ALL
SELECT 'FULL OUTER', COUNT(*) FROM customers c FULL OUTER JOIN orders o ON c.customer_id=o.customer_id;
```

**Output**

```
+------------+---------------+
| join_type  | rows_returned |
+------------+---------------+
| INNER      |           118 |
| LEFT       |           131 |
| RIGHT      |           120 |
| FULL OUTER |           133 |
+------------+---------------+
```

<p align="center"><img src="images/02_join_row_counts.png" alt="Bar chart of rows returned by INNER, LEFT, RIGHT and FULL OUTER joins on customers and orders: 118, 131, 120 and 133" width="900"></p>

> <font color='green'>**Result**</font> The four joins differ only in which unmatched rows survive.

| Join | Unmatched customers | Unmatched orders | Rows |
|:--|:-:|:-:|:-:|
| INNER | dropped | dropped | 118 |
| LEFT | kept (13) | dropped | 131 |
| RIGHT | dropped | kept (2) | 120 |
| FULL OUTER | kept (13) | kept (2) | 133 |

### <font color='green'>Extending it: when RIGHT or FULL is not available</font>

> <font color='purple'>**What if your DB Browser uses a SQLite version older than 3.39?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: the same two rows as the RIGHT JOIN, because a RIGHT JOIN keeps the same rows as a LEFT JOIN with the tables swapped.

```sql
SELECT o.order_id, o.customer_id, c.name
FROM orders o
LEFT JOIN customers c
  ON c.customer_id = o.customer_id
WHERE o.order_id IN (5010, 5011)
ORDER BY o.order_id;
```

**Output**

```
+----------+-------------+-------------+
| order_id | customer_id | name        |
+----------+-------------+-------------+
|     5010 |           3 | Kabir Singh |
|     5011 |          99 | NULL        |
+----------+-------------+-------------+
```

For a FULL join on an older SQLite, stack two LEFT JOINs with `UNION`, which also drops repeated rows:

```sql
SELECT COUNT(*) AS rows_returned
FROM (
  SELECT c.customer_id, o.order_id
  FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
  UNION
  SELECT c.customer_id, o.order_id
  FROM orders o LEFT JOIN customers c ON c.customer_id = o.customer_id
);
```

**Output**

```
+---------------+
| rows_returned |
+---------------+
|           133 |
+---------------+
```

> <font color='green'>**Result**</font> Swapping the tables gives the RIGHT JOIN rows. The `UNION` of both LEFT JOINs gives the same 133 rows as FULL OUTER JOIN.

> <font color='#b45309'>**Common mistake**</font> Leaving `order_id` out of this `UNION`. It removes every repeated row, so the count is right only when each row is unique. Here `order_id` makes each order row unique, and `customer_id` does the same for customers with no order.

### <font color='green'>Extending it: list the customers with no order</font>

> <font color='purple'>**Which customers have never ordered?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask which column to test for NULL. Expected: a column of `orders`, such as `o.order_id`, because it is NULL only when no order matched.

```sql
SELECT c.customer_id, c.name, c.city
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;
```

**Output**

```
+-------------+----------------+-----------+
| customer_id | name           | city      |
+-------------+----------------+-----------+
|           5 | Rohan Gupta    | Mumbai    |
|          12 | Tara Bose      | Delhi     |
|          17 | Yash Verma     | Hyderabad |
|          19 | Siddharth Roy  | Chennai   |
|          20 | Kavya Hegde    | Hyderabad |
|          23 | Manav Arora    | Pune      |
|          27 | Rahul Chopra   | Bengaluru |
|          28 | Anika Jain     | Pune      |
|          30 | Mira Sethi     | Bengaluru |
|          34 | Pranav Rane    | Delhi     |
|          37 | Naina Bedi     | Delhi     |
|          39 | Sara Fernandes | Hyderabad |
|          40 | Utkarsh Tiwari | Delhi     |
+-------------+----------------+-----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **LEFT JOIN** keeps all 40 customers.
- **WHERE o.order_id IS NULL** keeps only the rows where no order matched.
- **ORDER BY c.customer_id** gives the same order on every run.

> <font color='green'>**Result**</font> 13 customers have never ordered. These are the rows present in `customers` but absent from `orders`.

> <font color='#b45309'>**Common mistake**</font> This is the Problem Statement's bug. The same filter after an INNER JOIN returns nothing, because INNER JOIN already removed the customers with no order.

```sql
SELECT c.customer_id, c.name
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

**Output**

```
+-------------+------+
| customer_id | name |
+-------------+------+
+-------------+------+
```

### <font color='green'>Extending it: the same idea from the orders side</font>

> <font color='purple'>**Which orders point to a product that is not in the products table?**</font>

```sql
SELECT o.order_id, o.product_id, p.product_name
FROM orders o
LEFT JOIN products p
  ON o.product_id = p.product_id
WHERE p.product_id IS NULL
ORDER BY o.order_id;
```

**Output**

```
+----------+------------+--------------+
| order_id | product_id | product_name |
+----------+------------+--------------+
|     5006 |        999 | NULL         |
|     5042 |        999 | NULL         |
+----------+------------+--------------+
```

> <font color='green'>**Result**</font> Orders 5006 and 5042 use product number 999, which does not exist in `products`. Put the table that must keep all its rows on the left.

> <font color='#b45309'>**Common mistake**</font> Writing `= NULL` instead of `IS NULL`. Test it: `WHERE o.order_id = NULL` returns zero rows, even with 13 customers who have no order.

### <font color='purple'>Quiz 2</font>

**Question:** Which query returns the customers who have never placed an order?

**Options:**
- A) `FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL`
- B) `FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL`
- C) `FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE c.customer_id IS NULL`
- D) `FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id = NULL`

**Correct Answer:** A

**Explanation:**
- **A)** Correct. LEFT JOIN keeps all customers, and `o.order_id IS NULL` keeps those with no matching order.
- **B)** Wrong. INNER JOIN has already removed customers with no order, so the result is empty.
- **C)** Wrong. `c.customer_id` is never NULL for a customer row, so no rows are returned.
- **D)** Wrong. `= NULL` is never true in SQL. It returns zero rows. Use `IS NULL`.

---

## <font color='blue'>Topic 3: Count the Rows and Add a Third Table</font> `27 min`

> <font color='purple'>**customers has 40 rows. Why did the LEFT JOIN return 131?**</font>

Customer 5 has no orders and shows once. Customer 1 has many orders. The key `customer_id` is unique in `customers`, but it repeats in `orders`.

### <font color='green'>Example: predict the rows for one customer</font>

> <font color='purple'>**Customer 1 is one row in customers. Aarav Mehta placed 16 orders. How many rows does the join return for him?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 16 rows, one per matching order. Common guess: 1 row, because there is one customer.

```sql
SELECT COUNT(*) AS rows_returned
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
WHERE c.customer_id = 1;
```

**Output**

```
+---------------+
| rows_returned |
+---------------+
|            16 |
+---------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **COUNT(\*)** counts the rows the join produced.
- **WHERE c.customer_id = 1** limits the join to one customer.

> <font color='green'>**Result**</font> One customer row pairs with 16 order rows, so the join returns 16 rows.

$$\boxed{\text{rows} = \text{matched pairs} + \text{unmatched rows kept}}$$

### <font color='green'>Extending it: the key repeats on the orders side</font>

> <font color='purple'>**customers has 40 rows. How many rows do INNER and LEFT joins return across all customers?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction before running. Expected: INNER 118 (one per order with a customer), LEFT 131 (118 plus 13 customers with no order).

```sql
SELECT 'customers' AS result, COUNT(*) AS row_count
FROM customers
UNION ALL
SELECT 'INNER JOIN', COUNT(*)
FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id
UNION ALL
SELECT 'LEFT JOIN', COUNT(*)
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id;
```

**Output**

```
+------------+-----------+
| result     | row_count |
+------------+-----------+
| customers  |        40 |
| INNER JOIN |       118 |
| LEFT JOIN  |       131 |
+------------+-----------+
```

<p align="center"><img src="images/03_orders_per_customer.png" alt="Bar chart of customers by number of orders placed: 13 customers have none and one customer has 16" width="900"></p>

> <font color='green'>**Result**</font> The join is not limited to 40 rows. Rows follow the repeating side: 118 matched pairs plus 13 unmatched customers gives 131.

### <font color='green'>Extending it: when the key does not repeat</font>

> <font color='purple'>**Each order has one product. Does joining orders to products add rows?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "120, 118 or more than 120?" Give learners 30 seconds to respond in chat. Expected: LEFT 120, INNER 118.

```sql
SELECT 'orders' AS result, COUNT(*) AS row_count
FROM orders
UNION ALL
SELECT 'INNER JOIN products', COUNT(*)
FROM orders o INNER JOIN products p ON o.product_id = p.product_id
UNION ALL
SELECT 'LEFT JOIN products', COUNT(*)
FROM orders o LEFT JOIN products p ON o.product_id = p.product_id;
```

**Output**

```
+---------------------+-----------+
| result              | row_count |
+---------------------+-----------+
| orders              |       120 |
| INNER JOIN products |       118 |
| LEFT JOIN products  |       120 |
+---------------------+-----------+
```

> <font color='green'>**Result**</font> `product_id` is unique in `products`, so no order is repeated. LEFT JOIN keeps all 120 orders. INNER JOIN loses the 2 orders with product 999.

### <font color='green'>Example: join three tables</font>

> <font color='purple'>**How do we get the customer, the product and the amount for one order?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask which table sits in the middle. Expected: `orders`, because it holds both `customer_id` and `product_id`.

```sql
SELECT c.name, p.product_name, o.quantity * p.price AS amount
FROM orders o
INNER JOIN customers c
  ON o.customer_id = c.customer_id
INNER JOIN products p
  ON o.product_id = p.product_id
WHERE o.order_id <= 5005
ORDER BY o.order_id;
```

**Output**

```
+--------------+-----------------+--------+
| name         | product_name    | amount |
+--------------+-----------------+--------+
| Diya Nair    | Leather Belt    |   1947 |
| Vivaan Shah  | Linen Shirt     |   3297 |
| Ishita Das   | Canvas Backpack |   3897 |
| Ishaan Dutta | Silk Saree      |  10497 |
| Arjun Reddy  | Sports Watch    |   2499 |
+--------------+-----------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **FROM orders o** starts in the middle table that holds both keys.
- **First INNER JOIN** attaches the customer through `customer_id`.
- **Second INNER JOIN** attaches the product through `product_id`.
- **o.quantity \* p.price** works out the amount from two tables.

> <font color='green'>**Result**</font> Each join adds one table through one key. Three tables need two ON lines.

### <font color='green'>Extending it: revenue by city</font>

> <font color='purple'>**What is the revenue and the order count for each city?**</font>

```sql
SELECT c.city, COUNT(*) AS orders, SUM(o.quantity * p.price) AS revenue
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC, c.city;
```

**Output**

```
+-----------+--------+---------+
| city      | orders | revenue |
+-----------+--------+---------+
| Hyderabad |     24 |  117253 |
| Chennai   |     24 |   71059 |
| Bengaluru |     32 |   61050 |
| Delhi     |     16 |   51525 |
| Pune      |      9 |   31132 |
| Mumbai    |     11 |   26036 |
+-----------+--------+---------+
```

> <font color='green'>**Result**</font> `GROUP BY` works on the joined rows, as it did on one table. These 6 cities hold 116 orders, not 120.

### <font color='green'>Extending it: three tables with LEFT JOINs</font>

> <font color='purple'>**What changes if we use LEFT JOIN for both joins?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: a new row with a NULL city, for the 2 orders with an unknown customer. The 2 unknown-product orders join the count but add no revenue.

```sql
SELECT c.city, COUNT(*) AS orders, SUM(o.quantity * p.price) AS revenue
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC, c.city;
```

**Output**

```
+-----------+--------+---------+
| city      | orders | revenue |
+-----------+--------+---------+
| Hyderabad |     24 |  117253 |
| Chennai   |     24 |   71059 |
| Bengaluru |     32 |   61050 |
| Delhi     |     17 |   51525 |
| Pune      |      9 |   31132 |
| Mumbai    |     12 |   26036 |
| NULL      |      2 |    3898 |
+-----------+--------+---------+
```

> <font color='green'>**Result**</font> All 120 orders are counted. The `NULL` city holds 2 orders with an unknown customer, and Delhi and Mumbai each gain an order with an unknown product that has no price.

### <font color='purple'>Quiz 3</font>

**Question:** Table `A` has 5 customers. In table `B`, customer 1 appears 3 times, customer 2 appears once, and customers 3, 4 and 5 never appear. How many rows does `A LEFT JOIN B` on the customer key return?

**Options:**
- A) 5
- B) 4
- C) 9
- D) 7

**Correct Answer:** D

**Explanation:**
- **A)** Wrong. 5 would be correct only if each customer matched at most once.
- **B)** Wrong. 4 is the INNER JOIN count: 3 + 1 matched rows.
- **C)** Wrong. 9 adds the 4 matched rows to all 5 customers, counting the matched ones twice.
- **D)** Correct. 3 rows for customer 1, 1 row for customer 2, and 1 row each for customers 3, 4 and 5 gives $3 + 1 + 3 = 7$.

---

## <font color='blue'>Topic 4: Pick the Join and Read the Schema</font> `25 min`

> <font color='purple'>**Three teams, three questions. How do we decide the join before we write a line?**</font>

The rule is short: find the rows that must survive, then put that table on the left of a LEFT JOIN. If only matched rows matter, use INNER JOIN.

| Requirement | Rows that must survive | Join |
|:--|:--|:--|
| Marketing: every customer with an order count, including zero | all customers | `customers LEFT JOIN orders` |
| Finance: every order counted by category, even an unknown product | all orders | `orders LEFT JOIN products` |
| Support: only orders with a known customer and product | matched rows only | `INNER JOIN` on both keys |

### <font color='green'>Example: marketing needs every customer</font>

> <font color='purple'>**Show each customer with their number of orders, starting with the fewest.**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: customers with 0 orders come first. `COUNT(o.order_id)` skips NULLs, so non-buyers show 0.

```sql
SELECT c.customer_id, c.name, COUNT(o.order_id) AS orders
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY orders, c.customer_id
LIMIT 4;
```

**Output**

```
+-------------+---------------+--------+
| customer_id | name          | orders |
+-------------+---------------+--------+
|           5 | Rohan Gupta   |      0 |
|          12 | Tara Bose     |      0 |
|          17 | Yash Verma    |      0 |
|          19 | Siddharth Roy |      0 |
+-------------+---------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **customers c LEFT JOIN orders o** keeps all 40 customers, as marketing requires.
- **COUNT(o.order_id)** counts real orders only, so a customer with none gets 0.
- **GROUP BY** gives one row per customer, as in the last session.

> <font color='green'>**Result**</font> Marketing gets every customer, including the ones with 0 orders.

> <font color='#b45309'>**Common mistake**</font> `COUNT(*)` counts the NULL row too. Here it shows 1 for customers 5, 12 and 17 who have no order. Customer 18 really has 1 order.

```sql
SELECT c.customer_id, c.name, COUNT(*) AS orders
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY orders, c.customer_id
LIMIT 4;
```

**Output**

```
+-------------+--------------+--------+
| customer_id | name         | orders |
+-------------+--------------+--------+
|           5 | Rohan Gupta  |      1 |
|          12 | Tara Bose    |      1 |
|          17 | Yash Verma   |      1 |
|          18 | Pooja Pillai |      1 |
+-------------+--------------+--------+
```

### <font color='green'>Extending it: finance needs every order</font>

> <font color='purple'>**Finance counts orders by category. Which join keeps all 120 orders?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: LEFT JOIN from orders. A NULL category row will appear for the 2 orders with product 999.

```sql
SELECT p.category, COUNT(*) AS orders
FROM orders o
LEFT JOIN products p
  ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY orders DESC, p.category;
```

**Output**

```
+-------------+--------+
| category    | orders |
+-------------+--------+
| Accessories |     38 |
| Western     |     36 |
| Ethnic      |     23 |
| Footwear    |     21 |
| NULL        |      2 |
+-------------+--------+
```

> <font color='green'>**Result**</font> The 4 categories total 118 orders, and the `NULL` row holds the 2 orders with an unknown product. Finance sees the gap instead of missing it.

### <font color='green'>Extending it: support needs only fully valid orders</font>

> <font color='purple'>**Support wants only orders where both the customer and the product are known. How many?**</font>

```sql
SELECT COUNT(*) AS valid_orders
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id;
```

**Output**

```
+--------------+
| valid_orders |
+--------------+
|          116 |
+--------------+
```

> <font color='green'>**Result**</font> 116 of 120 orders are valid. Here dropping unmatched rows is the requirement, so INNER JOIN is the right join.

### <font color='green'>Example: read the schema before writing</font>

> <font color='purple'>**"Which cities spend the most on Ethnic wear?" Which tables, keys and columns does the diagram say we need?**</font>

<p align="center"><img src="images/01_schema.png" alt="Schema diagram: customers linked to orders by customer_id, and orders linked to products by product_id" width="900"></p>

#### <font color='#c2410c'>Logic Explanation</font>

- **City** lives in `customers`, so we need that table.
- **Category** lives in `products`, so we need that table.
- **Quantity** lives in `orders` and **price** lives in `products`. Revenue is $\text{quantity} \times \text{price}$.
- **No direct link** joins `customers` to `products`. The path runs through `orders`, using `customer_id` and `product_id`.
- **Which rows survive?** We want spend by city, so unmatched rows have no city or category. INNER JOIN is enough.

> <font color="red">**🎯 Instructor Note**</font> Ask learners to name the tables and keys from the picture before showing the query. Expected: 3 tables and 2 keys.

```sql
SELECT c.city, SUM(o.quantity * p.price) AS ethnic_revenue
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE p.category = 'Ethnic'
GROUP BY c.city
ORDER BY ethnic_revenue DESC, c.city;
```

**Output**

```
+-----------+----------------+
| city      | ethnic_revenue |
+-----------+----------------+
| Hyderabad |          70384 |
| Delhi     |          32392 |
| Chennai   |          20991 |
| Bengaluru |          12092 |
| Mumbai    |          11998 |
| Pune      |           3499 |
+-----------+----------------+
```

> <font color='green'>**Result**</font> The diagram told us the whole query: 3 tables, 2 keys and 4 columns. Hyderabad spends the most on Ethnic wear.

### <font color='purple'>Quiz 4</font>

**Question:** The finance team must report revenue for every order, including orders whose product is missing from `products`. Which join should connect `orders` and `products`?

**Options:**
- A) `orders INNER JOIN products`, because only matched rows are valid
- B) `orders LEFT JOIN products`, because every order must survive
- C) `products LEFT JOIN orders`, because products come first alphabetically
- D) `products INNER JOIN orders`, because the key is unique in `products`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong. INNER JOIN drops the orders with no matching product, which finance must keep.
- **B)** Correct. Orders must all survive, so `orders` goes on the left of a LEFT JOIN.
- **C)** Wrong. This keeps every product, not every order. Alphabetical order does not decide a join.
- **D)** Wrong. INNER JOIN still drops unmatched orders. A unique key does not decide which rows survive.

---

## <font color='blue'>Closing: Outcome & Summary</font> `13 min`

Back to the Problem Statement: how do we combine tables so the rows a report needs are not lost? We answer it with each topic once.

> <font color='purple'>**1. Match on a key (Topic 1) and keep the unmatched side (Topic 2): which customers have never ordered?**</font>

```sql
SELECT COUNT(*) AS never_ordered
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

**Output**

```
+---------------+
| never_ordered |
+---------------+
|            13 |
+---------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **LEFT JOIN on the key** keeps every customer (Topics 1 and 2).
- **IS NULL on `o.order_id`** keeps the customers with no matching order (Topic 2).

The analyst's INNER JOIN returned 0 rows. The right join finds 13 customers for the first-order offer.

> <font color='purple'>**2. Which cities do those 13 customers live in? (Topics 2 and 4)**</font>

```sql
SELECT c.city, COUNT(*) AS never_ordered
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
GROUP BY c.city
ORDER BY never_ordered DESC, c.city;
```

**Output**

```
+-----------+---------------+
| city      | never_ordered |
+-----------+---------------+
| Delhi     |             4 |
| Hyderabad |             3 |
| Bengaluru |             2 |
| Pune      |             2 |
| Chennai   |             1 |
| Mumbai    |             1 |
+-----------+---------------+
```

<p align="center"><img src="images/05_outcome.png" alt="Two bar charts comparing INNER JOIN only with the join chosen by the question: customers found who never ordered (0 versus 13) and orders kept in the 3-table report (116 versus 120)" width="900"></p>

> <font color='purple'>**3. Finance needs every order, even a messy one. What does the revenue report look like? (Topic 3)**</font>

Two LEFT JOINs from `orders` (Topic 3) keep all 120 orders. The `NULL` city is a visible row of 2 orders with an unknown customer, worth Rs 3,898. A chain of INNER JOINs would have hidden those 2 orders, and 2 more with an unknown product.

<p align="center"><img src="images/04_city_revenue.png" alt="Bar chart of revenue by city using LEFT JOINs, with an extra Unknown customer bar of Rs 3,898" width="900"></p>

### <font color='green'>Outcome</font>

| | INNER JOIN only | Join chosen by the question |
|:--|:-:|:-:|
| Customers found who never ordered | 0 | 13 |
| Orders kept in the 3-table report | 116 | 120 |
| Revenue shown (Rs) | 358,055 | 361,953 |

> <font color='green'>**Therefore,**</font> a join is a choice about which rows survive. Marketing, finance and support need different joins on the same tables. Find the rows that must survive, put that table on the left of a LEFT JOIN, and check the row count.

> <font color="red">**🎯 Instructor Note**</font> Poll reveal: an INNER JOIN of orders and products returns 118 rows; a LEFT JOIN returns 120. 131 was the customers-to-orders LEFT JOIN count.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Join two tables with INNER JOIN | Match rows on a key with `ON`, and write `table.column` when a name exists in both tables. |
| Compare INNER, LEFT, RIGHT and FULL OUTER | The four joins differ only in which unmatched rows survive: 118, 131, 120 and 133 rows. |
| Retrieve unmatched rows with LEFT JOIN | `LEFT JOIN ... WHERE o.order_id IS NULL` finds rows in one table with no match in the other. |
| Predict the row count | Rows follow the repeating side: matched pairs plus the unmatched rows kept. |
| Join three tables | Start from the middle table and add one table per key. Two joins need two ON lines. |
| Select the join for a requirement | Name the rows that must survive, then choose LEFT or INNER to protect them. |
| Analyze a schema diagram | Read the diagram for tables, keys and columns before writing any SQL. |
| **Practical value** | You can ask a report which rows it keeps, and avoid answers that quietly miss customers or orders. |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
