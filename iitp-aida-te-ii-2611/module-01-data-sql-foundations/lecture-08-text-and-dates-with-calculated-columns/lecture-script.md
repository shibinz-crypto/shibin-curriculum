# <font color='#1d4ed8'>Lecture Script: Text and Dates with Calculated Columns (SQLite)</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Clean and join the text | Apply string functions to clean and combine text columns | 30 |
| 2 | Read dates and count days | Extract year, month and day parts from a date column<br>Compute the interval between two date columns | 30 |
| 3 | Work out amounts and name them | Compute a derived column from arithmetic on existing columns<br>Format query output using column and table aliases | 22 |
| 4 | Tidy the numbers and find the gaps | Format numeric output using ROUND and an explicit type cast<br>Filter rows on missing values using IS NULL and IS NOT NULL | 25 |
| — | Closing: Outcome & Summary | | 13 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep opening the database to about 5 minutes. Spend the time on the date interval in Topic 2 and on missing values in Topic 4.
> Date parts and aliases move quickly; let learners type them.

---

## <font color='blue'>Scenario</font>

An Urban Company-style home services app records every booking in one table. Here is the path of a single booking, and what can go wrong with the data at each point.

```mermaid
flowchart LR
    A["Customer books<br>name and city are typed by hand"] --> B["Professional visits<br>visit date is filled in only then"]
    B --> C["Bill is worked out<br>price, quantity and discount"]
    C --> D["Customer may rate<br>many never do"]
    E["Follow-up team<br>needs one clean sheet"]
    D --> E
```

The follow-up team wants to call customers who booked days ago and are still waiting.

> <font color="red">**🎯 Instructor Note**</font> Urban Company is only the setting; do not claim it uses this data. The 130 bookings, people and prices are invented for teaching.
> Share `data/home_services.db` before class (`data/home_services.sql` builds the same table, `data/home_services.csv` is a copy). Treat 15 December 2026 as "today".

---

## <font color='blue'>Problem Statement</font>

A coordinator wanted to know how long customers wait for a visit. She subtracted the booking date from the visit date. The query ran with no error and showed `0` days for booking after booking.

She reported that visits happen on the same day, so nobody was asked to follow up. In the data, some customers had waited more than a week.

> <font color='purple'>**How do we turn raw booking rows into a clean follow-up sheet with correct days, correct amounts and no hidden gaps?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The query ran with no error and showed 0 days. Is the team that fast, or is the query wrong?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We stay in **DB Browser for SQLite** and write **SQL**, as in the last session. Each new tool is explained when we first use it.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `TRIM`, `LENGTH`, `UPPER`, `LOWER`, `SUBSTR`, `REPLACE`, `\|\|` | clean text and join it |
| 2 | `strftime`, `julianday` | take a date apart, count days between dates |
| 3 | `+ - * /`, `AS`, table alias | build new columns and give names |
| 4 | `ROUND`, `CAST`, `IS NULL`, `IS NOT NULL` | tidy numbers and find missing values |

---

## <font color='blue'>How: Walking Through the Follow-up Sheet</font>

```mermaid
flowchart LR
    A["Topic 1<br>Clean the text"] --> B["Topic 2<br>Dates and days"]
    B --> C["Topic 3<br>Amounts and names"]
    C --> D["Topic 4<br>Round and find gaps"]
    D --> E["Closing<br>Follow-up sheet"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Clean and Join the Text</font> `30 min`

> <font color='purple'>**A follow-up sheet starts with names and cities. Can we trust them as they are stored?**</font>

Last session you used `SELECT`, `DISTINCT`, `WHERE` and `ORDER BY` to choose rows and columns. Today we also change what is shown in a column.

Open `data/home_services.db` in DB Browser and go to the **Execute SQL** tab. The table is `bookings`.

| Column | What it holds |
|:--|:--|
| `booking_id` | one number per booking |
| `customer_name`, `city`, `area` | who and where; `area` may be empty |
| `service`, `status` | what was booked; `Completed`, `Pending` or `Cancelled` |
| `booked_date`, `visit_date` | text written as year-month-day; `visit_date` is empty until a visit happens |
| `price`, `quantity`, `discount_pct` | rupees per unit, number of units, discount in percent |
| `rating` | 1 to 5, or empty |

### <font color='green'>Example: how many cities do we have?</font>

> <font color='purple'>**The service runs in six cities. How many does the table think there are?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: many more than six, because of spaces and capitals. Common guess: exactly six.

```sql
SELECT DISTINCT city
FROM bookings
ORDER BY city;
```

**Output**

```
+------------+
| city       |
+------------+
|  Bengaluru |
|  Chennai   |
|  Delhi     |
|  Mumbai    |
|  Pune      |
| BENGALURU  |
| Bengaluru  |
| CHENNAI    |
| Chennai    |
| DELHI      |
| Delhi      |
| HYDERABAD  |
| Hyderabad  |
| MUMBAI     |
| Mumbai     |
| Pune       |
| bengaluru  |
| delhi      |
| hyderabad  |
| hyderabad  |
| mumbai     |
| mumbai     |
| pune       |
+------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `DISTINCT` treats two values as different if even one character differs.
- `Pune`, `pune ` and ` Pune` are three different pieces of text to SQLite.
- Some spaces sit at the start or end, where they are hard to see in a grid.

> <font color='green'>**Result**</font> Six real cities appear as 23 different values. A filter such as `city = 'Pune'` would miss rows.

<p align="center"><img src="images/01_city_spellings.png" alt="Bar chart of the number of bookings under each stored spelling of city, showing several spellings for each of the six cities" width="900"></p>

### <font color='green'>Extending it: measuring hidden spaces</font>

> <font color='purple'>**How can we prove that a name carries extra spaces?**</font>

`LENGTH` counts characters. `TRIM` removes spaces from both ends. `AS` gives the result column a short heading.

```sql
SELECT booking_id, customer_name,
       LENGTH(customer_name) AS len,
       LENGTH(TRIM(customer_name)) AS len_trim
FROM bookings
WHERE booking_id IN (5001, 5018, 5041)
ORDER BY booking_id;
```

**Output**

```
+------------+------------------+-----+----------+
| booking_id | customer_name    | len | len_trim |
+------------+------------------+-----+----------+
|       5001 | Harini Pillai    |  13 |       13 |
|       5018 |   Neha Malhotra  |  16 |       13 |
|       5041 | Bhavna  Shah     |  12 |       12 |
+------------+------------------+-----+----------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Counts the characters as stored.
- **Line 3** Removes the end spaces first, then counts.
- **Lines 5 and 6** Keep three sample bookings in id order.

> <font color='green'>**Result**</font> Booking 5018 loses 3 characters after `TRIM`. Booking 5041 has a double space in the middle, which `TRIM` does not touch.

### <font color='green'>Extending it: one spelling per city</font>

> <font color='purple'>**How do we write every city with one capital letter and no end spaces?**</font>

| Function | What it gives |
|:--|:--|
| `UPPER(x)`, `LOWER(x)` | English letters in capitals or small letters |
| `SUBSTR(x, start, length)` | part of the text, counting from 1; without `length`, the rest |
| `x \|\| y` | the two texts joined |

```sql
SELECT DISTINCT
       UPPER(SUBSTR(TRIM(city), 1, 1)) ||
       LOWER(SUBSTR(TRIM(city), 2)) AS city_clean
FROM bookings
ORDER BY city_clean;
```

**Output**

```
+------------+
| city_clean |
+------------+
| Bengaluru  |
| Chennai    |
| Delhi      |
| Hyderabad  |
| Mumbai     |
| Pune       |
+------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Takes the first letter of the trimmed city and capitalises it. `||` joins it to what follows.
- **Line 3** Takes the rest of the word in small letters.
- **Line 5** Sorts by the new heading.

> <font color='green'>**Result**</font> Exactly six cities remain. The stored table has not changed; only the result is cleaned.

### <font color='green'>Extending it: clean names for the call sheet</font>

> <font color='purple'>**Names need the same care, including the double spaces. What works?**</font>

`REPLACE(x, old, new)` swaps every `old` piece of text for `new`.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: all four names become capitals with single spaces. Ask which function handles booking 5041.

```sql
SELECT booking_id,
       UPPER(REPLACE(TRIM(customer_name), '  ', ' ')) AS name_clean
FROM bookings
WHERE booking_id IN (5018, 5041, 5122, 5124)
ORDER BY booking_id;
```

**Output**

```
+------------+---------------+
| booking_id | name_clean    |
+------------+---------------+
|       5018 | NEHA MALHOTRA |
|       5041 | BHAVNA SHAH   |
|       5122 | NEHA QURESHI  |
|       5124 | OMAR MALHOTRA |
+------------+---------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Works from the inside out: trim the ends, replace two spaces with one, then make capitals.
- Capitals for the whole name avoid guessing which letters inside a name should be capital.

> <font color='green'>**Result**</font> Every name has one style. One `REPLACE` fixes a double space; a longer run of spaces would need it again.

### <font color='green'>Extending it: joining columns</font>

> <font color='purple'>**Can we make one address label from `area` and `city`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: bookings without an area show `NULL` for the whole label, even though the city is known.

```sql
SELECT booking_id, area, city,
       area || ', ' || TRIM(city) AS label
FROM bookings
WHERE booking_id IN (5003, 5005, 5120, 5130)
ORDER BY booking_id;
```

**Output**

```
+------------+---------+-----------+-----------------+
| booking_id | area    | city      | label           |
+------------+---------+-----------+-----------------+
|       5003 | Baner   | Pune      | Baner, Pune     |
|       5005 | NULL    | Delhi     | NULL            |
|       5120 | Andheri |  Mumbai   | Andheri, Mumbai |
|       5130 | NULL    | Hyderabad | NULL            |
+------------+---------+-----------+-----------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `||` joins text. The text in quotes, `', '`, adds a comma and a space.
- `NULL` means "no value". Joining anything with `NULL` gives `NULL`.

> <font color='green'>**Result**</font> Two of the four labels are lost because their area is missing.

> <font color='#b45309'>**Common mistake**</font> Joining text with `+`. In SQLite `+` means addition, so it turns the names into numbers.

```sql
SELECT 'Neha' + 'Verma' AS with_plus,
       'Neha' || ' ' || 'Verma' AS with_pipes;
```

**Output**

```
+-----------+------------+
| with_plus | with_pipes |
+-----------+------------+
|         0 | Neha Verma |
+-----------+------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- Text that does not start with a number counts as `0` in arithmetic, and no error appears.

### <font color='purple'>Quiz 1</font>

**Question:** A city is stored as `' pune '`. Which expression shows `PUNE` with no spaces?

**Options:**
- A) `UPPER(city)`
- B) `TRIM(city)`
- C) `UPPER(TRIM(city))`
- D) `LOWER(TRIM(city))`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: capitals are applied but the spaces stay.
- **B)** Wrong: the spaces go but the letters stay small.
- **C)** Correct: it trims first and then makes capitals.
- **D)** Wrong: it gives `pune` in small letters.

---

## <font color='blue'>Topic 2: Read Dates and Count Days</font> `30 min`

> <font color='purple'>**The names are readable now. When did each customer book, and how long did they wait?**</font>

You met dates with Python's `datetime` module. SQLite has no separate date type, so our dates are text written as `YYYY-MM-DD`, and date functions read that text.

### <font color='green'>Example: year, month and day</font>

> <font color='purple'>**How do we take a booking date apart?**</font>

`strftime(format, date)` returns the piece named by the format.

| Format | Gives | For `2026-02-27` |
|:--|:--|:--|
| `'%Y'` | four-digit year | `2026` |
| `'%m'` | two-digit month | `02` |
| `'%d'` | two-digit day | `27` |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three new columns, with leading zeros kept, such as `01` and `02`.

```sql
SELECT booking_id, booked_date,
       strftime('%Y', booked_date) AS yr,
       strftime('%m', booked_date) AS mon,
       strftime('%d', booked_date) AS dy
FROM bookings
WHERE booking_id IN (5003, 5005, 5022)
ORDER BY booking_id;
```

**Output**

```
+------------+-------------+------+-----+----+
| booking_id | booked_date | yr   | mon | dy |
+------------+-------------+------+-----+----+
|       5003 | 2025-12-30  | 2025 | 12  | 30 |
|       5005 | 2026-01-03  | 2026 | 01  | 03 |
|       5022 | 2026-02-27  | 2026 | 02  | 27 |
+------------+-------------+------+-----+----+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 2 to 4** Each call reads the same date and returns one part, under its own heading.
- The `%` signs here are format codes, not the `LIKE` wildcard from last session.

> <font color='green'>**Result**</font> Booking 5003 was made on day 30 of month 12 of 2025. The parts come back as text.

### <font color='green'>Extending it: all bookings of one month</font>

> <font color='purple'>**Which bookings were made in December 2026?**</font>

```sql
SELECT booking_id, booked_date, status
FROM bookings
WHERE strftime('%Y-%m', booked_date) = '2026-12'
ORDER BY booking_id;
```

**Output**

```
+------------+-------------+---------+
| booking_id | booked_date | status  |
+------------+-------------+---------+
|       5122 | 2026-12-02  | Pending |
|       5123 | 2026-12-04  | Pending |
|       5124 | 2026-12-07  | Pending |
|       5125 | 2026-12-09  | Pending |
|       5126 | 2026-12-10  | Pending |
|       5127 | 2026-12-11  | Pending |
|       5128 | 2026-12-12  | Pending |
|       5129 | 2026-12-13  | Pending |
|       5130 | 2026-12-14  | Pending |
+------------+-------------+---------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- A format can hold several codes, so `'%Y-%m'` gives year and month together.
- Testing only `'%m'` against `'12'` would also pull in December 2025.

> <font color='green'>**Result**</font> 9 bookings were made in December 2026.

### <font color='green'>Extending it: the month that matches nothing</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: no rows. `strftime` returns the text `'12'`, which is not equal to the number `12`.

```sql
SELECT booking_id, booked_date
FROM bookings
WHERE strftime('%m', booked_date) = 12
ORDER BY booking_id;
```

**Output**

```
+------------+-------------+
| booking_id | booked_date |
+------------+-------------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- The left side is text and the right side is a number, so no row passes.
- Write the value in quotes, with its leading zero: `'02'`, `'12'`.

> <font color='green'>**Result**</font> An empty grid with no error. Compare date parts with text.

### <font color='green'>Extending it: the subtraction trap</font>

> <font color='purple'>**How many days passed between booking and visit? Can we just subtract?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask for the answer for booking 5082 first. Give learners 30 seconds to respond in chat. Expected output: `0`, not 9.

```sql
SELECT booking_id, booked_date, visit_date,
       visit_date - booked_date AS gap
FROM bookings
WHERE booking_id IN (5003, 5004, 5022, 5082)
ORDER BY booking_id;
```

**Output**

```
+------------+-------------+------------+-----+
| booking_id | booked_date | visit_date | gap |
+------------+-------------+------------+-----+
|       5003 | 2025-12-30  | 2026-01-02 |   1 |
|       5004 | 2025-12-31  | 2025-12-31 |   0 |
|       5022 | 2026-02-27  | 2026-03-02 |   0 |
|       5082 | 2026-08-11  | 2026-08-20 |   0 |
+------------+-------------+------------+-----+
```

#### <font color='#c2410c'>Logic Explanation</font>

- For arithmetic, SQLite reads the number at the start of each text: the year.
- So the result is one year minus another: `2026 - 2026 = 0`, and `2026 - 2025 = 1` for booking 5003.

> <font color='green'>**Result**</font> Every value is wrong or right only by luck, and no error appears. This is the coordinator's report.

### <font color='green'>Extending it: counting days with julianday</font>

`julianday(date)` turns a date into a running day number, so two of them can be subtracted.

$$\boxed{\text{days} = \text{julianday}(\text{later date}) - \text{julianday}(\text{earlier date})}$$

```sql
SELECT booking_id, booked_date, visit_date,
       julianday(visit_date) - julianday(booked_date) AS days
FROM bookings
WHERE booking_id IN (5003, 5004, 5022, 5082)
ORDER BY booking_id;
```

**Output**

```
+------------+-------------+------------+------+
| booking_id | booked_date | visit_date | days |
+------------+-------------+------------+------+
|       5003 | 2025-12-30  | 2026-01-02 |  3.0 |
|       5004 | 2025-12-31  | 2025-12-31 |  0.0 |
|       5022 | 2026-02-27  | 2026-03-02 |  3.0 |
|       5082 | 2026-08-11  | 2026-08-20 |  9.0 |
+------------+-------------+------------+------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Subtracts the booking day number from the visit day number. The answer has a decimal point because `julianday` returns a decimal number.

> <font color='green'>**Result**</font> The true waits are 3, 0, 3 and 9 days. Year ends and month ends are handled for us: 30 December to 2 January is 3 days.

<p align="center"><img src="images/02_date_gap.png" alt="Grouped bar chart for bookings 5003, 5004, 5022 and 5082 comparing plain subtraction, which gives 1, 0, 0 and 0, with the true waits of 3, 0, 3 and 9 days" width="900"></p>

### <font color='green'>Extending it: who waited longest, and who is still waiting</font>

> <font color='purple'>**Which completed visits took 8 days or more?**</font>

```sql
SELECT booking_id, booked_date, visit_date,
       julianday(visit_date) - julianday(booked_date) AS days
FROM bookings
WHERE julianday(visit_date) - julianday(booked_date) >= 8
ORDER BY days DESC, booking_id;
```

**Output**

```
+------------+-------------+------------+------+
| booking_id | booked_date | visit_date | days |
+------------+-------------+------------+------+
|       5082 | 2026-08-11  | 2026-08-20 |  9.0 |
|       5100 | 2026-10-02  | 2026-10-10 |  8.0 |
+------------+-------------+------------+------+
```

A `Pending` booking has no visit date, so we measure up to our fixed "today".

```sql
SELECT booking_id, booked_date,
       julianday('2026-12-15') - julianday(booked_date) AS waiting
FROM bookings
WHERE status = 'Pending'
ORDER BY waiting DESC, booking_id;
```

**Output**

```
+------------+-------------+---------+
| booking_id | booked_date | waiting |
+------------+-------------+---------+
|       5121 | 2026-11-27  |    18.0 |
|       5122 | 2026-12-02  |    13.0 |
|       5123 | 2026-12-04  |    11.0 |
|       5124 | 2026-12-07  |     8.0 |
|       5125 | 2026-12-09  |     6.0 |
|       5126 | 2026-12-10  |     5.0 |
|       5127 | 2026-12-11  |     4.0 |
|       5128 | 2026-12-12  |     3.0 |
|       5129 | 2026-12-13  |     2.0 |
|       5130 | 2026-12-14  |     1.0 |
+------------+-------------+---------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- A calculation can sit in `WHERE` as well as after `SELECT`.
- We type the date instead of asking for the current day, so the result is the same whenever it is run.

> <font color='green'>**Result**</font> Two completed visits took 8 days or more, and the oldest pending booking has waited 18 days.

### <font color='purple'>Quiz 2</font>

**Question:** Which expression gives the number of days from `booked_date` to `visit_date`, even across a month end?

**Options:**
- A) `julianday(visit_date) - julianday(booked_date)`
- B) `visit_date - booked_date`
- C) `strftime('%d', visit_date) - strftime('%d', booked_date)`
- D) `julianday(booked_date) - julianday(visit_date)`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: later day number minus earlier day number.
- **B)** Wrong: it subtracts the years only.
- **C)** Wrong: from 27 February to 2 March it gives `2 - 27 = -25`.
- **D)** Wrong: the order is reversed, so the answer is negative.

---

## <font color='blue'>Topic 3: Work Out Amounts and Name Them</font> `22 min`

> <font color='purple'>**The team also wants to quote the bill on the call. The table stores price, quantity and discount, but no amount. Can the query work it out?**</font>

A **derived column** is calculated from other columns while the query runs. Nothing new is stored.

### <font color='green'>Example: amount before discount</font>

> <font color='purple'>**What is price times quantity for a few bookings?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a fourth number column, `gross`. Ask learners to work out booking 5015 by hand first.

```sql
SELECT booking_id, price, quantity,
       price * quantity AS gross
FROM bookings
WHERE booking_id IN (5003, 5015, 5062, 5116)
ORDER BY booking_id;
```

**Output**

```
+------------+-------+----------+-------+
| booking_id | price | quantity | gross |
+------------+-------+----------+-------+
|       5003 |   499 |        2 |   998 |
|       5015 |   899 |        3 |  2697 |
|       5062 |  3499 |        1 |  3499 |
|       5116 |   199 |        2 |   398 |
+------------+-------+----------+-------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Multiplies the two columns of each row and names the answer `gross`.

> <font color='green'>**Result**</font> Booking 5015 is 899 × 3 = 2697 rupees before discount.

### <font color='green'>Extending it: the discount, and whole-number division</font>

> <font color='purple'>**15 percent of 2697 is 404.55. What will SQLite say?**</font>

$$\text{discount} = \frac{\text{price} \times \text{quantity} \times \text{discount\_pct}}{100}$$

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the two columns differ. A whole number divided by a whole number drops the decimal part.

```sql
SELECT booking_id, discount_pct,
       price * quantity * discount_pct / 100 AS whole_div,
       price * quantity * discount_pct / 100.0 AS decimal_div
FROM bookings
WHERE booking_id IN (5003, 5015, 5116)
ORDER BY booking_id;
```

**Output**

```
+------------+--------------+-----------+-------------+
| booking_id | discount_pct | whole_div | decimal_div |
+------------+--------------+-----------+-------------+
|       5003 |           10 |        99 |        99.8 |
|       5015 |           15 |       404 |      404.55 |
|       5116 |           15 |        59 |        59.7 |
+------------+--------------+-----------+-------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** All values are whole numbers, so the answer is cut to a whole number.
- **Line 3** `100.0` is a decimal number, so the division keeps the decimals.

> <font color='green'>**Result**</font> Writing `100` instead of `100.0` silently changes the bill. Unlike `/` in Python, SQLite's `/` keeps only the whole part for two whole numbers.

### <font color='green'>Extending it: column aliases for a readable sheet</font>

> <font color='purple'>**Can the headings read the way the team speaks?**</font>

An **alias** is a temporary name given with `AS`. A name with spaces goes in double quotes. Single quotes are for text values.

```sql
SELECT booking_id AS "Booking",
       price * quantity AS "Before Discount",
       price * quantity * (100 - discount_pct) / 100.0 AS "Amount to Pay"
FROM bookings
WHERE booking_id IN (5003, 5015, 5062, 5116)
ORDER BY "Amount to Pay" DESC, "Booking";
```

**Output**

```
+---------+-----------------+---------------+
| Booking | Before Discount | Amount to Pay |
+---------+-----------------+---------------+
|    5062 |            3499 |        3499.0 |
|    5015 |            2697 |       2292.45 |
|    5003 |             998 |         898.2 |
|    5116 |             398 |         338.3 |
+---------+-----------------+---------------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Paying after a 15 percent discount means paying 85 percent, which is `(100 - discount_pct) / 100.0`. The brackets are worked out first.
- **Line 6** `ORDER BY` can use the alias.

> <font color='green'>**Result**</font> The sheet now has plain headings, with the largest amount first.

<p align="center"><img src="images/03_amounts.png" alt="Stacked bar chart for four bookings showing the amount to pay and the discount that together make the amount before discount" width="900"></p>

### <font color='green'>Extending it: a table alias</font>

> <font color='purple'>**Can the table get a short name too?**</font>

```sql
SELECT b.booking_id, b.booked_date,
       b.price * b.quantity AS gross
FROM bookings AS b
WHERE b.service = 'Full Home Cleaning' AND b.status = 'Pending'
ORDER BY b.booking_id;
```

**Output**

```
+------------+-------------+-------+
| booking_id | booked_date | gross |
+------------+-------------+-------+
|       5122 | 2026-12-02  |  3499 |
+------------+-------------+-------+
```

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. After `AS b`, the table is called `b` inside this query.

```sql
SELECT bookings.service
FROM bookings AS b;
```

**Output**

```
no such column: bookings.service
```

#### <font color='#c2410c'>Logic Explanation</font>

- `FROM bookings AS b` gives the table the short name `b` for this query only.
- `b.price` means "the `price` column of `b`".
- Once an alias is given, use it; the full table name is no longer recognised there.

> <font color='green'>**Result**</font> A table alias keeps longer queries short and shows where each column comes from.

### <font color='purple'>Quiz 3</font>

**Question:** For a price of 250, quantity 1 and discount 5 percent, which column shows `12.5` under the heading `Discount Amount`?

**Options:**
- A) `price * quantity * discount_pct / 100 AS "Discount Amount"`
- B) `price * quantity * discount_pct / 100.0 AS Discount Amount`
- C) `'price * quantity * discount_pct / 100.0' AS "Discount Amount"`
- D) `price * quantity * discount_pct / 100.0 AS "Discount Amount"`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: whole-number division gives `12`.
- **B)** Wrong: a two-word name without double quotes is a syntax error.
- **C)** Wrong: single quotes make it plain text, so the formula itself is shown.
- **D)** Correct: decimal division and a quoted alias.

---

## <font color='blue'>Topic 4: Tidy the Numbers and Find the Gaps</font> `25 min`

> <font color='purple'>**Amounts such as 2292.45 are awkward to read out, and some rows have no visit or rating. How do we tidy the first and find the second?**</font>

### <font color='green'>Example: ROUND and CAST side by side</font>

> <font color='purple'>**For this exercise we add an 18 percent service tax. How should the total be shown?**</font>

The 18 percent is an exercise rule invented for teaching, not any company's real pricing.

| Tool | What it does |
|:--|:--|
| `ROUND(x, n)` | rounds to `n` decimal places; `ROUND(x)` rounds to a whole value, still shown as a decimal |
| `CAST(x AS INTEGER)` | changes the type to whole number by cutting off the decimals |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: for booking 5003, `ROUND` gives 1060.0 and `CAST` gives 1059. Common guess: they match.

```sql
SELECT booking_id,
       price * quantity * (100 - discount_pct) * 118 / 10000.0 AS total,
       ROUND(price * quantity * (100 - discount_pct) * 118 / 10000.0, 1) AS one_dp,
       ROUND(price * quantity * (100 - discount_pct) * 118 / 10000.0) AS rounded,
       CAST(price * quantity * (100 - discount_pct) * 118 / 10000.0 AS INTEGER) AS cut
FROM bookings
WHERE booking_id IN (5003, 5015, 5116)
ORDER BY booking_id;
```

**Output**

```
+------------+----------+--------+---------+------+
| booking_id | total    | one_dp | rounded | cut  |
+------------+----------+--------+---------+------+
|       5003 | 1059.876 | 1059.9 |  1060.0 | 1059 |
|       5015 | 2705.091 | 2705.1 |  2705.0 | 2705 |
|       5116 |  399.194 |  399.2 |   399.0 |  399 |
+------------+----------+--------+---------+------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Amount after discount, times 118 percent, divided once at the end.
- **Lines 3 and 4** Round to one decimal place and to a whole value.
- **Line 5** `CAST` drops everything after the point.

> <font color='green'>**Result**</font> `ROUND` goes to the nearest value; `CAST` to a whole number only cuts. Use `ROUND` for money shown to people.

### <font color='green'>Extending it: where you put the CAST</font>

> <font color='purple'>**`CAST(x AS REAL)` makes a value decimal. Does it matter where it goes?**</font>

```sql
SELECT booking_id,
       CAST(price * quantity * discount_pct AS REAL) / 100 AS cast_first,
       CAST(price * quantity * discount_pct / 100 AS REAL) AS cast_late
FROM bookings
WHERE booking_id = 5015;
```

**Output**

```
+------------+------------+-----------+
| booking_id | cast_first | cast_late |
+------------+------------+-----------+
|       5015 |     404.55 |     404.0 |
+------------+------------+-----------+
```

```sql
SELECT booking_id,
       CAST(julianday(visit_date) - julianday(booked_date) AS INTEGER) AS days
FROM bookings
WHERE booking_id = 5082;
```

**Output**

```
+------------+------+
| booking_id | days |
+------------+------+
|       5082 |    9 |
+------------+------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- In `cast_first`, the value is decimal before the division, so the decimals survive.
- In `cast_late`, the whole-number division has already lost them; casting afterwards does not bring them back.
- For day counts from our dates there are no fractions, so `CAST` simply shows `9` instead of `9.0`.

> <font color='green'>**Result**</font> Cast before dividing.

### <font color='green'>Extending it: the test that finds nothing</font>

> <font color='purple'>**Which bookings have no rating?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: no rows with `= NULL`. Ask learners why, when empty ratings are visible in the table.

```sql
SELECT booking_id, rating
FROM bookings
WHERE rating = NULL;
```

**Output**

```
+------------+--------+
| booking_id | rating |
+------------+--------+
```

```sql
SELECT booking_id, service, rating
FROM bookings
WHERE rating IS NULL AND status = 'Completed'
ORDER BY booking_id;
```

**Output** (first 5 of 20 rows)

```
+------------+-------------------+--------+
| booking_id | service           | rating |
+------------+-------------------+--------+
|       5003 | Bathroom Cleaning |   NULL |
|       5016 | Plumber Visit     |   NULL |
|       5017 | Electrician Visit |   NULL |
|       5018 | Electrician Visit |   NULL |
|       5022 | AC Service        |   NULL |
+------------+-------------------+--------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- `NULL` means the value is unknown. Comparing with `=` gives neither true nor false, so `WHERE` keeps nothing.
- `IS NULL` asks the right question: is the value missing?

> <font color='green'>**Result**</font> 20 completed bookings have no rating. JSON `null` became `None` in Python; here the same gap is `NULL`.

### <font color='green'>Extending it: IS NOT NULL</font>

> <font color='purple'>**Among customers who did rate, who gave 3 or less in Mumbai's Powai area?**</font>

```sql
SELECT booking_id, service, rating
FROM bookings
WHERE rating IS NOT NULL AND rating <= 3
  AND area = 'Powai'
ORDER BY booking_id;
```

**Output**

```
+------------+------------+--------+
| booking_id | service    | rating |
+------------+------------+--------+
|       5048 | AC Service |      3 |
|       5105 | AC Service |      3 |
+------------+------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `IS NOT NULL` keeps rows that have a rating. The second test already skips empty ratings, but the first states the intent clearly.

> <font color='green'>**Result**</font> These are the rated visits in Powai that need attention.

### <font color='green'>Extending it: one gap, two meanings</font>

> <font color='purple'>**Does an empty `visit_date` always mean a customer is waiting?**</font>

```sql
SELECT DISTINCT status
FROM bookings
WHERE visit_date IS NULL
ORDER BY status;
```

**Output**

```
+-----------+
| status    |
+-----------+
| Cancelled |
| Pending   |
+-----------+
```

#### <font color='#c2410c'>Logic Explanation</font>

- Cancelled bookings have no visit date either.
- A waiting list needs both tests: the date is missing and the status is `Pending`.

> <font color='green'>**Result**</font> An empty value needs a second column to say why it is empty.

<p align="center"><img src="images/04_missing_visits.png" alt="Bar chart of bookings with no visit date, split into pending and cancelled" width="900"></p>

### <font color='purple'>Quiz 4</font>

**Question:** Which `WHERE` clause keeps completed bookings that have no rating?

**Options:**
- A) `WHERE status = 'Completed' AND rating = NULL`
- B) `WHERE status = 'Completed' AND rating IS NULL`
- C) `WHERE status = 'Completed' AND rating IS NOT NULL`
- D) `WHERE status = 'Completed' AND rating = 0`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `= NULL` never keeps a row.
- **B)** Correct: it asks whether the rating is missing.
- **C)** Wrong: it keeps the bookings that do have a rating.
- **D)** Wrong: an empty value is not the number 0.

---

## <font color='blue'>Closing: Outcome & Summary</font> `13 min`

Back to the follow-up team. We build the sheet of customers who have been pending for 5 days or more on 15 December 2026.

> <font color='purple'>**1. How are the customer and city shown?**</font>

Trimmed, single-spaced and in one capital style (Topic 1).

> <font color='purple'>**2. How long has each customer waited?**</font>

Day numbers, never plain subtraction, with the booking month taken from the date (Topic 2).

> <font color='purple'>**3. What is the bill, and who belongs on the sheet?**</font>

A derived amount with a clear heading (Topic 3), rounded, for rows that are `Pending` with no visit date (Topic 4).

```sql
SELECT b.booking_id AS "Booking", strftime('%m', b.booked_date) AS "Month",
  UPPER(REPLACE(TRIM(b.customer_name), '  ', ' ')) AS "Customer",
  UPPER(SUBSTR(TRIM(b.city), 1, 1)) || LOWER(SUBSTR(TRIM(b.city), 2)) AS "City",
  CAST(julianday('2026-12-15') - julianday(b.booked_date) AS INTEGER) AS "Days Waiting",
  ROUND(b.price * b.quantity * (100 - b.discount_pct) / 100.0) AS "Amount"
FROM bookings AS b
WHERE b.status = 'Pending' AND b.visit_date IS NULL
  AND julianday('2026-12-15') - julianday(b.booked_date) >= 5
ORDER BY "Days Waiting" DESC, b.booking_id;
```

**Output**

```
+---------+-------+---------------+-----------+--------------+--------+
| Booking | Month | Customer      | City      | Days Waiting | Amount |
+---------+-------+---------------+-----------+--------------+--------+
|    5121 | 11    | JYOTI IYER    | Delhi     |           18 | 1199.0 |
|    5122 | 12    | NEHA QURESHI  | Pune      |           13 | 2974.0 |
|    5123 | 12    | MANAV MENON   | Hyderabad |           11 | 1199.0 |
|    5124 | 12    | OMAR MALHOTRA | Chennai   |            8 | 1398.0 |
|    5125 | 12    | TARUN SETHI   | Pune      |            6 |  998.0 |
|    5126 | 12    | SNEHA SHAH    | Pune      |            5 |  189.0 |
+---------+-------+---------------+-----------+--------------+--------+
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Month part (Topic 2) and clean name (Topic 1), with column aliases (Topic 3).
- **Line 3** One spelling per city (Topic 1).
- **Line 4** Days waiting as a whole number (Topics 2 and 4).
- **Line 5** Derived amount, rounded (Topics 3 and 4). The sheet quotes it before any tax.
- **Lines 6 to 9** Table alias (Topic 3), the missing-value test (Topic 4), the 5-day rule (Topic 2) and the sort order.

<p align="center"><img src="images/05_follow_up.png" alt="Horizontal bar chart of days waiting for the six customers on the follow-up sheet, longest first" width="900"></p>

### <font color='green'>Outcome</font>

| | Coordinator's report | Follow-up sheet |
|:--|:-:|:-:|
| Wait for booking 5082 | 0 days | 9 days |
| Method | subtract the text dates | `julianday` difference |
| Pending 5 days or more, to call | none | 6 |
| Names and cities | as typed | cleaned |

> <font color='green'>**Therefore,**</font> the team was not that fast; the query was wrong. We get a sheet we can act on by cleaning the text, counting days with `julianday`, naming and rounding the amounts, and testing for missing values with `IS NULL`.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: no error did not mean a right answer. Booking 5082 waited 9 days, not 0.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| String functions | `TRIM`, `REPLACE`, `UPPER`, `LOWER`, `SUBSTR` clean text; `\|\|` joins it, and a `NULL` part makes the result `NULL` |
| Year, month and day | `strftime` with `'%Y'`, `'%m'`, `'%d'` returns text |
| Interval between dates | Subtract `julianday` values, later minus earlier |
| Derived column | Calculate from existing columns; divide by `100.0` to keep decimals |
| Column and table aliases | `AS "Heading"` for columns, `FROM bookings AS b` for the table |
| ROUND and CAST | `ROUND` goes to the nearest; `CAST AS INTEGER` cuts; cast before dividing |
| IS NULL and IS NOT NULL | The only correct tests for missing values |
| **Practical value** | You can turn a raw export into a call sheet or a bill list, and check the numbers before anyone acts on them |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
