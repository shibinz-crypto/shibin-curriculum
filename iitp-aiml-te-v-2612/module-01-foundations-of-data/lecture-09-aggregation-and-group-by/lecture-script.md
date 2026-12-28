# <font color='#1d4ed8'>Lecture Script: Aggregation and GROUP BY (SQLite)</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Summarise a column and count it three ways | Aggregate a column using COUNT, SUM, AVG, MIN and MAX<br>Explain the difference between COUNT(*), COUNT(column) and COUNT(DISTINCT column) | 32 |
| 2 | Build one line per store | Aggregate rows per category using GROUP BY | 22 |
| 3 | Keep the right rows and the right groups | Filter aggregated groups using HAVING<br>Compare WHERE and HAVING by the stage of the query each filters | 30 |
| 4 | Repair a grouped query and trace its order | Debug a GROUP BY query that fails on a non-aggregated column<br>Trace the logical execution order of the clauses in a SELECT statement | 24 |
| — | Closing: Outcome & Summary | | 12 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep the five aggregate functions in Topic 1 to about 10 minutes. Spend the time on the three counts in Topic 1 and on WHERE against HAVING in Topic 3.

> Learners type every query; the grouped query in Topic 4 needs a slow read.

---

## <font color='blue'>Scenario</font>

A Blinkit-style quick-delivery grocery app runs five dark stores. On Monday, the area manager meets the data analyst and asks three things. The orders table holds one row for every order placed from 1 to 26 December 2026.

| What the area manager asks | What the table holds |
|:--|:--|
| "How is each store doing?" | 120 order rows, not one line per store |
| "Which stores are too small to judge?" | store names repeated on every row |
| "Which busy store has unhappy customers?" | a rating that is empty on many rows |

> <font color="red">**🎯 Instructor Note**</font> Blinkit is only the setting; do not claim it uses this data. The 120 orders, stores and ratings are invented for teaching.

> Share `data/quick_orders.db` before class (`data/quick_orders.sql` builds the same table, `data/quick_orders.csv` is a copy). Treat 27 December 2026 as "today".

---

## <font color='blue'>Problem Statement</font>

The analyst built a store scorecard in a hurry. For the number of orders she counted the `rating` column. The sheet showed Powai with 18 orders. She also ranked every store by its average rating, and Saket came out the weakest.

The area manager planned extra support for Saket. Saket had only 9 orders, and its average came from 5 ratings. Powai, with far more orders and a low rating, was left alone.

> <font color='purple'>**How do we turn 120 order rows into one trustworthy line per store, and decide which stores need attention?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The scorecard says Powai has 18 orders, and the table has 30 rows for Powai. Which number is right?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We stay in **DB Browser for SQLite** and write **SQL**, as in the last two sessions. Each new tool is explained when we first use it.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `COUNT(DISTINCT ...)` | turn many rows into one number |
| 2 | `GROUP BY` | one summary line for each category |
| 3 | `HAVING`, `WHERE` | filter groups, or filter rows |
| 4 | the clause order, a repaired `GROUP BY` | find why a query behaves as it does |

---

## <font color='blue'>How: Walking Through the Store Scorecard</font>

```mermaid
flowchart LR
    A["Topic 1<br>Summarise and count"] --> B["Topic 2<br>One line per store"]
    B --> C["Topic 3<br>Filter rows and groups"]
    C --> D["Topic 4<br>Repair and trace"]
    D --> E["Closing<br>Which store needs attention"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Summarise a Column and Count It Three Ways</font> `32 min`

> <font color='purple'>**The scorecard was wrong on its first number. Before we build it again, what does a single summary of the orders look like?**</font>

In the last two sessions you used `SELECT`, `WHERE` and `ORDER BY` to choose rows, then `AS` and `ROUND` to shape columns and `IS NULL` to find gaps. Those queries return one output row for every table row they keep. Today a query returns one row for a whole set of rows.

Open `data/quick_orders.db` in DB Browser and go to the **Execute SQL** tab. The table is `orders`.

| Column | What it holds |
|:--|:--|
| `order_id` | one number per order |
| `store`, `category` | the dark store, and the main kind of item in the basket |
| `order_date`, `status` | text as year-month-day; `Delivered` or `Cancelled` |
| `amount` | order value in rupees |
| `rating` | 1 to 5; empty (`NULL`) when the customer gave none |
| `coupon_code` | the code used; empty when no coupon was applied |
| `customer_id` | who ordered; the same customer can order again |

### <font color='green'>Example: one summary of the whole table</font>

> <font color='purple'>**How many orders are there, and what is their total, average, smallest and largest amount?**</font>

An **aggregate function** reads a whole column and returns one value. `COUNT(*)` counts rows, `SUM` adds, `AVG` averages, `MIN` and `MAX` return the smallest and largest value.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: one row, not 120. Common guess: five rows, one per function.

```sql
SELECT COUNT(*) AS orders,
       SUM(amount) AS total_amount,
       ROUND(AVG(amount), 2) AS avg_amount,
       MIN(amount) AS smallest,
       MAX(amount) AS largest
FROM orders;
```

**Output**

```
+--------+--------------+------------+----------+---------+
| orders | total_amount | avg_amount | smallest | largest |
+--------+--------------+------------+----------+---------+
| 120    | 50467        | 420.56     | 42       | 1362    |
+--------+--------------+------------+----------+---------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `COUNT(*)` counts every row, whatever it holds.
- **Lines 2, 4 and 5** `SUM`, `MIN` and `MAX` read the `amount` column.
- **Line 3** `AVG` averages `amount`; `ROUND` (from last session) trims it to 2 decimals.
- **Line 6** There is no `WHERE`, so all rows are read.

> <font color='green'>**Result**</font> The 120 orders collapse to one row: a total of 50467 rupees, an average of 420.56, from 42 to 1362.

### <font color='green'>Extending it: the same summary for one store</font>

> <font color='purple'>**Does the summary change when we keep only Powai's rows?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction first. Expected: the same five columns, from the 30 Powai rows. WHERE picks the rows, then the functions read them.

```sql
SELECT COUNT(*) AS orders,
       SUM(amount) AS total_amount,
       ROUND(AVG(amount), 2) AS avg_amount,
       MIN(amount) AS smallest,
       MAX(amount) AS largest
FROM orders
WHERE store = 'Powai';
```

**Output**

```
+--------+--------------+------------+----------+---------+
| orders | total_amount | avg_amount | smallest | largest |
+--------+--------------+------------+----------+---------+
| 30     | 11723        | 390.77     | 53       | 1243    |
+--------+--------------+------------+----------+---------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 5** The same five functions as before.
- **Line 7** `WHERE` keeps Powai's rows first, so the functions read only those 30 rows.

> <font color='green'>**Result**</font> Only the rows that pass `WHERE` are summarised. Powai has 30 orders and a smaller average than the whole table.

### <font color='green'>Extending it: three ways to count</font>

> <font color='purple'>**The scorecard counted the rating column and got 18 for Powai. What does each kind of count really count?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll first: will COUNT(*) and COUNT(rating) match? Expected: no. Common guess: they match.

```sql
SELECT COUNT(*) AS all_rows,
       COUNT(rating) AS rated,
       COUNT(coupon_code) AS with_coupon,
       COUNT(DISTINCT customer_id) AS customers,
       COUNT(DISTINCT store) AS stores
FROM orders;
```

**Output**

```
+----------+-------+-------------+-----------+--------+
| all_rows | rated | with_coupon | customers | stores |
+----------+-------+-------------+-----------+--------+
| 120      | 73    | 43          | 58        | 5      |
+----------+-------+-------------+-----------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `COUNT(*)` counts rows.
- **Line 2** `COUNT(rating)` counts rows where `rating` is not `NULL`.
- **Line 3** `COUNT(coupon_code)` does the same for the coupon column.
- **Lines 4 and 5** `COUNT(DISTINCT x)` counts different values once each, so a repeat customer counts once.

<p align="center"><img src="images/01_count_variations.png" alt="Bar chart of five counts on the orders table: 120 rows, 73 rated, 43 with a coupon, 58 distinct customers and 5 distinct stores" width="900"></p>

> <font color='green'>**Result**</font> `COUNT(*)` gives 120 orders, `COUNT(rating)` gives 73 rated ones, `COUNT(coupon_code)` gives 43 coupon orders. 120 orders came from 58 different customers in 5 stores.

### <font color='green'>Extending it: where the missing ratings went</font>

> <font color='purple'>**Is it true that 120 orders minus 73 rated orders leaves the unrated ones?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: 47. Link back to IS NULL from last session.

```sql
SELECT COUNT(*) AS rating_is_null
FROM orders
WHERE rating IS NULL;
```

**Output**

```
+----------------+
| rating_is_null |
+----------------+
| 47             |
+----------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `IS NULL` keeps only the orders with no rating.
- **Line 1** `COUNT(*)` counts the rows that are left.

> <font color='green'>**Result**</font> 47 + 73 = 120. Of today's functions, only `COUNT(*)` counts a row whose value is `NULL`; the others skip it.

### <font color='green'>Extending it: an average that skips empty values</font>

> <font color='purple'>**What happens to the average if the empty ratings are skipped, and what if we wrongly divide by all 120 rows?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask learners which of the last two columns they trust. Expected: avg_rating, because AVG divides by the 73 rated rows.

```sql
SELECT SUM(rating) AS rating_total,
       COUNT(rating) AS rated,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(SUM(rating) * 1.0 / COUNT(*), 2) AS wrong_avg
FROM orders;
```

**Output**

```
+--------------+-------+------------+-----------+
| rating_total | rated | avg_rating | wrong_avg |
+--------------+-------+------------+-----------+
| 287          | 73    | 3.93       | 2.39      |
+--------------+-------+------------+-----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The sum of the 73 stored ratings.
- **Line 2** `COUNT(rating)` gives 73, the rated orders.
- **Line 3** `AVG(rating)` divides that sum by 73, the count of non-empty values.
- **Line 4** Dividing by `COUNT(*)` uses 120 and pulls the answer down. The `* 1.0` keeps the decimals.

> <font color='green'>**Result**</font> `AVG` ignores `NULL`, so 287 divided by 73 gives 3.93. Dividing by all 120 rows gives 2.39, a wrong answer.

### <font color='purple'>Quiz 1</font>

**Question:** The orders table has 120 rows, and 73 of them have a rating. Which query returns 73?

**Options:**
- A) `SELECT COUNT(*) FROM orders;`
- B) `SELECT COUNT(rating) FROM orders;`
- C) `SELECT COUNT(DISTINCT rating) FROM orders;`
- D) `SELECT SUM(rating) FROM orders;`

**Correct Answer:** B

**Explanation:**
- **A)** `COUNT(*)` counts every row and returns 120.
- **B)** `COUNT(rating)` counts only rows where `rating` is not `NULL`, which is 73.
- **C)** `COUNT(DISTINCT rating)` counts different rating values, and returns 5 (the values 1 to 5 that appear).
- **D)** `SUM(rating)` adds the ratings and returns 287, not a count.

---

## <font color='blue'>Topic 2: Build One Line per Store</font> `22 min`

> <font color='purple'>**One summary for all stores hides the problem. How do we get one line for each store?**</font>

### <font color='green'>Example: orders and amounts for each store</font>

> <font color='purple'>**For each of the five stores, how many orders, how much money and what average amount?**</font>

`GROUP BY store` puts the rows into one group for each different store. Each aggregate function then runs once for every group.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 5 rows, one per store. Common guess: 120 rows.

```sql
SELECT store,
       COUNT(*) AS orders,
       SUM(amount) AS total_amount,
       ROUND(AVG(amount), 2) AS avg_amount
FROM orders
GROUP BY store
ORDER BY store;
```

**Output**

```
+---------------+--------+--------------+------------+
|     store     | orders | total_amount | avg_amount |
+---------------+--------+--------------+------------+
| Gachibowli    | 26     | 10213        | 392.81     |
| Indiranagar   | 34     | 15722        | 462.41     |
| Koregaon Park | 21     | 9128         | 434.67     |
| Powai         | 30     | 11723        | 390.77     |
| Saket         | 9      | 3681         | 409.0      |
+---------------+--------+--------------+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `store` is the group label. It can be shown because it is in `GROUP BY`.
- **Lines 2 to 4** Each function works inside one store's group.
- **Line 6** `GROUP BY store` makes the five groups.
- **Line 7** `ORDER BY` sorts the five result lines.

<p align="center"><img src="images/02_orders_per_store.png" alt="Grouped bar chart of orders for each of five stores, comparing COUNT(*) with COUNT(rating)" width="900"></p>

> <font color='green'>**Result**</font> The 120 rows become 5 lines. Indiranagar is the largest with 34 orders, and Saket is the smallest with 9.

### <font color='green'>Extending it: the scorecard's mistake, per store</font>

> <font color='purple'>**Which count did the analyst put on the sheet for each store?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: the rated column. Powai shows 18 there and 30 for COUNT(*).

```sql
SELECT store, COUNT(*) AS orders,
       COUNT(rating) AS rated
FROM orders
GROUP BY store
ORDER BY store;
```

**Output**

```
+---------------+--------+-------+
|     store     | orders | rated |
+---------------+--------+-------+
| Gachibowli    | 26     | 16    |
| Indiranagar   | 34     | 24    |
| Koregaon Park | 21     | 10    |
| Powai         | 30     | 18    |
| Saket         | 9      | 5     |
+---------------+--------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `COUNT(*)` counts every order in the store's group.
- **Line 2** `COUNT(rating)` counts only the rated orders in the same group.

> <font color='green'>**Result**</font> `COUNT(rating)` gave the analyst 18 for Powai, but Powai received 30 orders. Counting orders needs `COUNT(*)`.

> <font color="red">**🎯 Instructor Note**</font> Learners may now spot the poll answer. Ask them to hold it until the Closing.

### <font color='green'>Extending it: group by category after a filter</font>

> <font color='purple'>**Which category brings in the most money from delivered orders?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction. Expected: Household, with the highest basket values, not the most orders.

```sql
SELECT category,
       COUNT(*) AS orders,
       SUM(amount) AS total_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY category
ORDER BY total_amount DESC, category;
```

**Output**

```
+-----------------------+--------+--------------+
|       category        | orders | total_amount |
+-----------------------+--------+--------------+
| Household             | 15     | 12723        |
| Personal Care         | 19     | 11792        |
| Beverages             | 21     | 6757         |
| Snacks                | 21     | 6410         |
| Dairy and Eggs        | 16     | 3700         |
| Fruits and Vegetables | 13     | 2841         |
+-----------------------+--------+--------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** `WHERE` keeps delivered rows before any group is made.
- **Line 6** The six categories are the groups.
- **Line 7** Biggest total first; `category` breaks ties.

> <font color='green'>**Result**</font> Household earns the most with only 15 delivered orders. Beverages and Snacks have 21 orders each but earn less.

### <font color='green'>Extending it: group by two columns</font>

> <font color='purple'>**Can one query give each store's delivered and cancelled orders side by side?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: 10 rows, one per store and status pair.

```sql
SELECT store, status, COUNT(*) AS orders
FROM orders
GROUP BY store, status
ORDER BY store, status;
```

**Output**

```
+---------------+-----------+--------+
|     store     |  status   | orders |
+---------------+-----------+--------+
| Gachibowli    | Cancelled | 5      |
| Gachibowli    | Delivered | 21     |
| Indiranagar   | Cancelled | 1      |
| Indiranagar   | Delivered | 33     |
| Koregaon Park | Cancelled | 4      |
| Koregaon Park | Delivered | 17     |
| Powai         | Cancelled | 4      |
| Powai         | Delivered | 26     |
| Saket         | Cancelled | 1      |
| Saket         | Delivered | 8      |
+---------------+-----------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Both group columns are shown, with one count for each group.
- **Line 3** Two columns in `GROUP BY` make one group for each different pair.

> <font color='green'>**Result**</font> A group is one distinct pair of `store` and `status`, so 5 stores and 2 statuses give 10 groups.

### <font color='purple'>Quiz 2</font>

**Question:** Which query returns the number of orders and the total amount for each category?

**Options:**
- A) `SELECT category, COUNT(*), SUM(amount) FROM orders;`
- B) `SELECT category, COUNT(*), SUM(amount) FROM orders GROUP BY amount;`
- C) `SELECT COUNT(*), SUM(amount) FROM orders ORDER BY category;`
- D) `SELECT category, COUNT(*), SUM(amount) FROM orders GROUP BY category;`

**Correct Answer:** D

**Explanation:**
- **A)** Without `GROUP BY` the functions return one row for the whole table, not one row per category.
- **B)** `GROUP BY amount` makes a group for each different amount, not for each category.
- **C)** `ORDER BY` only sorts. The result is still one row for the whole table.
- **D)** `GROUP BY category` makes one group per category, and each function runs inside its group.

---

## <font color='blue'>Topic 3: Keep the Right Rows and the Right Groups</font> `30 min`

> <font color='purple'>**Saket has only 9 orders. How do we leave small stores out of the scorecard?**</font>

### <font color='green'>Example: keep stores with at least 20 orders</font>

> <font color='purple'>**Which stores have 20 orders or more?**</font>

`HAVING` filters groups after they are formed and the functions have run. It is the place for a condition on an aggregate, such as `COUNT(*) >= 20`.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 4 stores. Saket (9 orders) is removed.

```sql
SELECT store, COUNT(*) AS orders
FROM orders
GROUP BY store
HAVING COUNT(*) >= 20
ORDER BY store;
```

**Output**

```
+---------------+--------+
|     store     | orders |
+---------------+--------+
| Gachibowli    | 26     |
| Indiranagar   | 34     |
| Koregaon Park | 21     |
| Powai         | 30     |
+---------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** The five store groups are formed.
- **Line 4** Each group's own `COUNT(*)` is tested. Groups below 20 are dropped.
- **Line 5** The surviving groups are sorted.

> <font color='green'>**Result**</font> Saket is dropped and four stores remain. `HAVING` judged each store as a whole, not each order.

### <font color='green'>Extending it: filter on a different aggregate</font>

> <font color='purple'>**Which stores have an average rating below 4?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction. Expected: Saket, Powai and Koregaon Park. Common guess: only the busiest store.

```sql
SELECT store, COUNT(*) AS orders,
       ROUND(AVG(rating), 2) AS avg_rating
FROM orders
GROUP BY store
HAVING AVG(rating) < 4
ORDER BY avg_rating, store;
```

**Output**

```
+---------------+--------+------------+
|     store     | orders | avg_rating |
+---------------+--------+------------+
| Saket         | 9      | 3.0        |
| Powai         | 30     | 3.33       |
| Koregaon Park | 21     | 3.9        |
+---------------+--------+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `AVG(rating)` is worked out inside each store's group and rounded for display.
- **Line 5** `HAVING` tests the unrounded average of each group.

> <font color='green'>**Result**</font> Three stores average below 4. Saket's 3.0 comes from only 5 rated orders, so it needs care.

### <font color='green'>Extending it: a group filter in WHERE</font>

> <font color='purple'>**Can we write the same group condition in WHERE?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll first: does it run, or fail? Expected: it fails. The output is SQLite's error message; DB Browser may add its own words around it.

```sql
SELECT store, COUNT(*) AS orders
FROM orders
WHERE COUNT(*) >= 20
GROUP BY store;
```

**Output**

```
misuse of aggregate: COUNT()
```

#### <font color='#c2410c'>Logic Explanation</font>

- `WHERE` runs on single rows, before any group exists. A row has no group count yet.
- `HAVING` runs after the groups are formed, so it can read `COUNT(*)`, `AVG(...)` and the other aggregates.

> <font color='#b45309'>**Common mistake**</font> Writing an aggregate in `WHERE`. Move that condition to `HAVING`, and keep conditions on plain columns in `WHERE`.

### <font color='green'>Extending it: WHERE and HAVING together</font>

> <font color='purple'>**Which stores still have 20 orders or more once we count only delivered orders?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction. Expected: three stores. Koregaon Park has 21 orders but only 17 delivered.

```sql
SELECT store, COUNT(*) AS orders
FROM orders
WHERE status = 'Delivered'
GROUP BY store
HAVING COUNT(*) >= 20
ORDER BY store;
```

**Output**

```
+-------------+--------+
|    store    | orders |
+-------------+--------+
| Gachibowli  | 21     |
| Indiranagar | 33     |
| Powai       | 26     |
+-------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `WHERE` drops cancelled rows before any group is made.
- **Line 5** `HAVING` then tests each store's count of delivered orders.

<p align="center"><img src="images/03_where_vs_having.png" alt="Grouped bar chart of orders per store for all orders and delivered orders, with a dashed line at 20 showing Koregaon Park falling below it" width="900"></p>

| | `WHERE status = 'Delivered'` | `HAVING COUNT(*) >= 20` |
|:--|:--|:--|
| Filters | single order rows | whole store groups |
| Stage | before `GROUP BY` | after `GROUP BY` |
| Can read `COUNT(*)` | no | yes |
| Effect here | 120 rows become 105 | 5 groups become 3 |

> <font color='green'>**Result**</font> `WHERE` first removed 15 cancelled orders. Then `HAVING` kept the stores with 20 delivered orders or more, so Koregaon Park (17) joined Saket (8) outside the list.

### <font color='purple'>Quiz 3</font>

**Question:** Which query lists the stores with at least 25 delivered orders?

**Options:**
- A) `SELECT store, COUNT(*) FROM orders WHERE status = 'Delivered' GROUP BY store HAVING COUNT(*) >= 25;`
- B) `SELECT store, COUNT(*) FROM orders WHERE COUNT(*) >= 25 GROUP BY store;`
- C) `SELECT store, COUNT(*) FROM orders GROUP BY store HAVING COUNT(*) >= 25;`
- D) `SELECT store, COUNT(*) FROM orders WHERE status = 'Delivered' AND COUNT(*) >= 25 GROUP BY store;`

**Correct Answer:** A

**Explanation:**
- **A)** `WHERE` keeps delivered rows, then `HAVING` keeps groups with 25 or more. This gives Indiranagar and Powai.
- **B)** An aggregate in `WHERE` is an error: `COUNT(*)` does not exist before the groups are formed.
- **C)** `HAVING` is right, but with no `WHERE` it counts cancelled orders too and returns three stores, not two.
- **D)** The aggregate test is still in `WHERE`, so the query fails whatever else it contains.

---

## <font color='blue'>Topic 4: Repair a Grouped Query and Trace Its Order</font> `24 min`

> <font color='purple'>**The analyst also tried to show a category beside each store's count. What does that query really do?**</font>

### <font color='green'>Example: a column that is not in GROUP BY</font>

> <font color='purple'>**What happens when we select `category` but group only by `store`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Many learners expect an error. SQLite runs it and fills in one category per group. The categories on your screen may differ from these.

```sql
SELECT store, category, COUNT(*) AS orders
FROM orders
GROUP BY store
ORDER BY store;
```

**Output**

```
+---------------+-----------------------+--------+
|     store     |       category        | orders |
+---------------+-----------------------+--------+
| Gachibowli    | Fruits and Vegetables | 26     |
| Indiranagar   | Beverages             | 34     |
| Koregaon Park | Snacks                | 21     |
| Powai         | Personal Care         | 30     |
| Saket         | Household             | 9      |
+---------------+-----------------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `category` is neither inside an aggregate nor in `GROUP BY`.
- **Line 3** There is one group for each store, so one row can show only one category.
- SQLite picks the `category` of one row in each group. This query does not control which.

> <font color='green'>**Result**</font> The query runs, and Indiranagar seems to have 34 `Beverages` orders. It has only 8. The category is arbitrary, so the output is misleading.

> <font color='#b45309'>**Common mistake**</font> Trusting a query because it ran. SQLite lets this one through, so you must check the rule yourself.

**The rule:** every column in `SELECT` is either in `GROUP BY` or inside an aggregate function.

The same mistake fails in two ways, depending on the database.

| Database | What happens to this query |
|:--|:--|
| SQLite (used here) | runs with no error and shows an arbitrary `category` |
| MySQL (default settings), PostgreSQL | stops with an error about `category`, because it is not in `GROUP BY` or an aggregate |

To debug it in any database, test each item in `SELECT` against the rule.

| Item in `SELECT` | In `GROUP BY`? | Inside an aggregate? | Verdict |
|:--|:-:|:-:|:--|
| `store` | yes | no | allowed |
| `category` | no | no | **breaks the rule** |
| `COUNT(*)` | no | yes | allowed |

> <font color="red">**🎯 Instructor Note**</font> Hide the Verdict column and ask which item breaks the rule. Give learners 30 seconds to respond in chat.
> Only the SQLite result was run for this lecture; the MySQL and PostgreSQL behaviour comes from their official manuals.

### <font color='green'>Extending it: fix it by adding the column to GROUP BY</font>

> <font color='purple'>**If we want a line for each store and category pair, what do we change?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: 6 rows for Powai, one per category. The orders add up to 30.

```sql
SELECT store, category, COUNT(*) AS orders
FROM orders
WHERE store = 'Powai'
GROUP BY store, category
ORDER BY category;
```

**Output**

```
+-------+-----------------------+--------+
| store |       category        | orders |
+-------+-----------------------+--------+
| Powai | Beverages             | 8      |
| Powai | Dairy and Eggs        | 5      |
| Powai | Fruits and Vegetables | 2      |
| Powai | Household             | 3      |
| Powai | Personal Care         | 4      |
| Powai | Snacks                | 8      |
+-------+-----------------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `WHERE` keeps Powai only, so the result stays short.
- **Line 4** `category` is now a group column, so it has one value in every group.

> <font color='green'>**Result**</font> Adding `category` to `GROUP BY` gives one honest line per pair. Powai's six lines add up to 30 orders.

### <font color='green'>Extending it: fix it by using an aggregate</font>

> <font color='purple'>**If we want one line per store only, how can we still say something about category?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: a count of different categories. Saket has 4, the others 6.

```sql
SELECT store,
       COUNT(DISTINCT category) AS categories,
       COUNT(*) AS orders
FROM orders
GROUP BY store
ORDER BY store;
```

**Output**

```
+---------------+------------+--------+
|     store     | categories | orders |
+---------------+------------+--------+
| Gachibowli    | 6          | 26     |
| Indiranagar   | 6          | 34     |
| Koregaon Park | 6          | 21     |
| Powai         | 6          | 30     |
| Saket         | 4          | 9      |
+---------------+------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `category` is now inside an aggregate, so each store gives one value.
- **Line 5** The groups are still one per store.

> <font color='green'>**Result**</font> `COUNT(DISTINCT category)` summarises the column honestly. The store lines are back to 5, and every selected column is allowed.

### <font color='green'>Extending it: the order a query's clauses run in</font>

> <font color='purple'>**The next query uses seven clauses. In what order does the database apply them?**</font>

`LIMIT 2` keeps only the first two result lines.

> <font color="red">**🎯 Instructor Note**</font> Ask learners to number the clauses from 1 on a sheet. Expected: they will start with SELECT because it is written first.

```sql
SELECT store, COUNT(*) AS orders,
       ROUND(AVG(rating), 2) AS avg_rating
FROM orders
WHERE status = 'Delivered'
GROUP BY store
HAVING COUNT(*) >= 20
ORDER BY avg_rating, store
LIMIT 2;
```

**Output**

```
+------------+--------+------------+
|   store    | orders | avg_rating |
+------------+--------+------------+
| Powai      | 26     | 3.33       |
| Gachibowli | 21     | 4.13       |
+------------+--------+------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

We write `SELECT` first, but the database works through the clauses in a different logical order.

| Stage | Clause | What it does on this query | What is left |
|:-:|:--|:--|:--|
| 1 | `FROM` | reads the `orders` table | 120 rows |
| 2 | `WHERE` | keeps delivered rows | 105 rows |
| 3 | `GROUP BY` | forms one group per store | 5 groups |
| 4 | `HAVING` | keeps groups with 20 or more orders | 3 groups |
| 5 | `SELECT` | works out each column, such as `AVG(rating)` | 3 lines |
| 6 | `ORDER BY` | sorts by the `avg_rating` column | 3 lines |
| 7 | `LIMIT` | keeps the first 2 lines | 2 lines |

<p align="center"><img src="images/04_clause_stages.png" alt="Bar chart showing 120 rows after FROM, 105 rows after WHERE, 5 groups after GROUP BY and 3 groups after HAVING" width="900"></p>

- `WHERE` cannot see `COUNT(*)` because it runs before `GROUP BY` (stage 2 before stage 3).
- `ORDER BY` can use the name `avg_rating` because `SELECT` has already created it (stage 5 before stage 6).

> <font color='green'>**Result**</font> Powai (3.33) and Gachibowli (4.13) are the two stores with the lowest average among stores that have 20 delivered orders.

> <font color="red">**🎯 Instructor Note**</font> This is the logical order, the order that explains the results. The database may run steps in another physical order but must give the same answer.

### <font color='purple'>Quiz 4</font>

**Question:** Which list shows the logical order in which these clauses run: FROM, WHERE, GROUP BY, HAVING, SELECT and ORDER BY?

**Options:**
- A) FROM, GROUP BY, WHERE, HAVING, SELECT, ORDER BY
- B) SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY
- C) FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY
- D) FROM, WHERE, HAVING, GROUP BY, SELECT, ORDER BY

**Correct Answer:** C

**Explanation:**
- **A)** `GROUP BY` cannot come before `WHERE`. The rows are filtered before they are grouped.
- **B)** `SELECT` is written first, but it runs after the groups are formed.
- **C)** Rows are read, filtered, grouped, the groups are filtered, columns are worked out and then results are sorted.
- **D)** `HAVING` filters groups, so it needs `GROUP BY` to run first.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

We return to the area manager's question: which store needs attention, and which numbers can we trust?

> <font color='purple'>**1. How many orders did Powai really receive? (Topics 1 and 2)**</font>

`COUNT(*)` counts rows, and `COUNT(rating)` counts only rated rows. For Powai, the table holds 30 orders in all and 18 rated ones. The scorecard showed the smaller number. Delivered orders alone number 26.

> <font color='purple'>**2. Which stores are large enough to judge, and how do they rate? (Topics 2 to 4)**</font>

```sql
SELECT store, COUNT(*) AS orders,
       COUNT(DISTINCT customer_id) AS customers,
       COUNT(rating) AS rated, SUM(amount) AS revenue,
       ROUND(AVG(rating), 2) AS avg_rating
FROM orders
WHERE status = 'Delivered'
GROUP BY store
HAVING COUNT(*) >= 20
ORDER BY avg_rating, store;
```

**Output**

```
+-------------+--------+-----------+-------+---------+------------+
|    store    | orders | customers | rated | revenue | avg_rating |
+-------------+--------+-----------+-------+---------+------------+
| Powai       | 26     | 22        | 18    | 10366   | 3.33       |
| Gachibowli  | 21     | 17        | 16    | 7790    | 4.13       |
| Indiranagar | 33     | 25        | 24    | 15477   | 4.46       |
+-------------+--------+-----------+-------+---------+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 4** Aggregate functions (Topic 1): three kinds of count, a sum and an average.
- **Line 5** `FROM` runs first (Topic 4).
- **Line 6** `WHERE` keeps delivered rows before grouping (Topic 3).
- **Line 7** One group per store (Topic 2).
- **Line 8** `HAVING` drops stores below 20 delivered orders (Topic 3).
- **Line 9** `ORDER BY` runs last (Topic 4). Every selected column is a group column or an aggregate.

<p align="center"><img src="images/05_store_scorecard.png" alt="Horizontal bar chart of average rating for each store, with Saket and Koregaon Park in grey for having under 20 delivered orders and Powai highlighted as the lowest among stores that qualify" width="900"></p>

### <font color='green'>Outcome</font>

| | Analyst's scorecard | Rebuilt scorecard |
|:--|:-:|:-:|
| Powai orders | 18 (rated only) | 26 delivered, 30 in all |
| Stores ranked | all 5 | 3 with 20+ delivered orders |
| Weakest store named | Saket (9 orders) | Powai (average 3.33) |
| Saket's rating | 3.0 | 3.0 from 5 ratings, too few to judge |

> <font color='green'>**Therefore,**</font> the area manager should look at Powai first. It is busy and has the lowest average among stores with enough orders. We reached it by counting with `COUNT(*)`, grouping by store, filtering rows with `WHERE`, filtering groups with `HAVING`, and keeping every selected column in `GROUP BY` or inside an aggregate.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: the table is right, with 30 rows. The 18 on the scorecard counted only the rated orders.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Aggregate functions | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` turn a column into one value |
| COUNT variations | `COUNT(*)` counts rows; `COUNT(column)` skips `NULL`; `COUNT(DISTINCT column)` counts different values |
| GROUP BY | One summary line for each distinct value of the grouping column |
| HAVING | Filters groups after the aggregates are worked out |
| WHERE and HAVING | `WHERE` filters rows before grouping; `HAVING` filters groups after it |
| Debugging GROUP BY | Every selected column is in `GROUP BY` or inside an aggregate; some databases stop with an error, SQLite runs and shows an arbitrary value |
| Clause order | `FROM`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `ORDER BY`, `LIMIT` |
| **Practical value** | You can turn thousands of rows into a trustworthy report line for each group, and check that each count means what you think |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
