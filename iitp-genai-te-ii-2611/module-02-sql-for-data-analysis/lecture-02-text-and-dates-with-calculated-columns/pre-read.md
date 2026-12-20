## <span style="color:#2F7DDE">Text and Dates with Calculated Columns</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Text and Dates with Calculated Columns"]
  Q["<b>The Big Question</b><br/><i>How can stored names and dates answer new questions?</i>"]
  CV["<b>Course use case</b><br/>Cleaning 2,000 chatbot user names and counting days since each signed up"]
  RL["<b>Real-world example</b><br/>Keeping a family birthday calendar"]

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

Have you ever wondered how a phone knows that a birthday is 5 days away?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> ready-made tools to fix capital letters and join a name with a relation.
- <span style="color:#D9660B">**Determine**</span> the year, month and day hidden inside each birth date.
- <span style="color:#D9660B">**Calculate**</span> the days from buying a gift to the birthday itself.
- <span style="color:#D9660B">**Solve**</span> a Rs 1000 gift split among 3 people, shown to 2 decimals or whole rupees.
- <span style="color:#D9660B">**Apply**</span> clear short headings to your results, and a short nickname to your table.
- <span style="color:#D9660B">**Demonstrate**</span> how to list members with a blank gift date, and those with one filled.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Text functions, Date parts, Date difference, Calculated columns named with AS (column and table aliases).
> You will also meet ROUND and CAST, Missing values (IS NULL).
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your family keeps birthdays in one shared list. One cousin typed "RAVI" and another typed "meera". The list shows birth dates, but not how long you have to shop. So you count days on your fingers and hope you are right.

A <span style="color:#D9660B">**calculated column**</span> means a new column of answers, worked out from stored data when you ask.

AI and data work often needs such cleaning and counting before anyone can use the data.

> <span style="color:#2F7DDE">**Think about it:**</span> How would you prepare this list if it held 300 relatives?

---

### <span style="color:#2F7DDE">The Birthday Calendar Puzzle</span>

Here are 4 lines from the family calendar, saved as a table.

| Name | Relation | Born on | Next birthday | Gift bought on | Gift price (Rs) |
|:----:|:--------:|:-------:|:-------------:|:--------------:|:---------------:|
| meera | Grandma | 1958-01-14 | 2027-01-14 | 2026-12-05 | 1000 |
| RAVI | Uncle | 1985-02-03 | 2027-02-03 | (blank) | 800 |
| aNu | Sister | 2012-03-22 | 2027-03-22 | 2026-12-18 | 500 |
| kabir | Cousin | 2016-01-09 | 2027-01-09 | (blank) | 400 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Show every name in a neat, matching style.
- See how early each gift was bought.
- Spot the gifts you still need to buy.

Here is how it might start. You do not need to understand it yet.

```sql
SELECT UPPER(name) AS member,
  strftime('%m', born_on) AS birth_month
FROM family;
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How could you turn "meera" into "Meera" without retyping it?
> - If a gift date is blank, what should the day count show?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which members were born in January?**
Hint: Look at the middle part of each birth date.

**2. What is the gap in days between Meera's gift purchase and her birthday?**
Hint: Count the rest of December first, then the January days.

**3. Three people share Meera's gift price. How would you write each share?**
Hint: Decide the number of digits to keep after the point.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can one request tidy names and count days for a whole family?**</span>
>
> What should happen to a row when one of its dates is missing?
