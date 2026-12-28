## <span style="color:#2F7DDE">Aggregation and GROUP BY</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Aggregation and GROUP BY"]
  Q["<b>The Big Question</b><br/><i>How can one request turn a pile of rows into a few clear numbers?</i>"]
  CV["<b>Course use case</b><br/>Turning 120 quick-delivery orders into one summary line for each of 5 stores"]
  RL["<b>Real-world example</b><br/>Totalling a school canteen's snack slips at the end of the week"]

  CUR ==> Q
  Q ==>|&nbsp;Used in the course&nbsp;| CV
  Q ==>|&nbsp;Seen in real life&nbsp;| RL

  classDef currSes fill:#ffe0b2,stroke:#ef6c00,color:#4e342e,stroke-width:3px
  classDef ask fill:#e3f2fd,stroke:#1565c0,color:#0d47a1,stroke-width:3px
  classDef val fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20

  class CUR currSes
  class Q ask
  class CV,RL val

  linkStyle default stroke-width:3px
```

---

### <span style="color:#2F7DDE">What You'll Learn</span>

Have you ever wondered how a canteen owner knows the week's earnings without reading every slip?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> why 6 canteen slips can give three different counts.
- <span style="color:#D9660B">**Calculate**</span> the total, the average, the smallest and the largest price from those slips.
- <span style="color:#D9660B">**Use**</span> one request to total each snack's sales and keep only snacks above Rs 50.
- <span style="color:#D9660B">**Compare**</span> hiding single slips with hiding whole snack totals.
- <span style="color:#D9660B">**Trace**</span> the order in which the parts of one request run.
- <span style="color:#D9660B">**Check**</span> a request that shows a loose detail beside a total, and repair it.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> COUNT, SUM, AVG, MIN and MAX; COUNT variations; GROUP BY; HAVING; WHERE vs HAVING.
> You will also meet Fixing GROUP BY errors and The order a query's clauses run in.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Every afternoon, the canteen owner drops a paper slip into a box for each snack sold. On Friday, 40 slips wait on the table. Adding them by hand is slow. Of the 40 slips, 28 carry a coupon code and 12 carry none. The owner wants the week's money and one line for each snack.

An <span style="color:#D9660B">**aggregate**</span> means one number worked out from a whole group of rows.

In data work, aggregates turn thousands of stored rows into a short report that a person can read.

> <span style="color:#2F7DDE">**Think about it:**</span> If you count only the coupon codes, what number of snacks would you report?

---

### <span style="color:#2F7DDE">The Canteen Slip Puzzle</span>

Here are 6 slips from the box, saved as a table.

| Slip | Snack | Price (Rs) | Coupon |
|:----:|:-----:|:----------:|:------:|
| 1 | Samosa | 20 | (blank) |
| 2 | Juice | 30 | WEEK10 |
| 3 | Samosa | 20 | WEEK10 |
| 4 | Sandwich | 50 | (blank) |
| 5 | Juice | 30 | (blank) |
| 6 | Samosa | 20 | (blank) |

<span style="color:#D9660B">**What you want to happen:**</span>

- See the total money, and the average, smallest and largest price.
- See the money each snack earned.
- Hide the snacks that earned Rs 50 or less.

Here is how it might start. You do not need to understand it yet.

```sql
SELECT snack, SUM(price)
FROM slips
GROUP BY snack;
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might the number of coupon codes differ from the number of slips?
> - Why can the slip number not sit beside a snack's total?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What is the total money from the 6 slips?**
Hint: Add the 6 prices.

**2. What is the number of slips with a coupon code, and the number of slips in all?**
Hint: A blank is not a code, but the slip still exists.

**3. Which snacks earned more than Rs 50 in total?**
Hint: Add each snack's prices first, then compare.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can one request give each snack's total and hide the small ones?**</span>
>
> Should hiding happen before the adding, or after it?
