## <span style="color:#2F7DDE">Python Files and Data Handling</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Python Files and Data Handling"]
  Q["<b>The Big Question</b><br/><i>How can your program remember information after it stops?</i>"]
  CV["<b>Course use case</b><br/>A script reads 200 quiz scores from a saved sheet and finds the average"]
  RL["<b>Real-world example</b><br/>Keeping a household expense diary for daily spending"]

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

Have you ever wondered how last week's spending is still there when you open your diary today?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> your program to open a saved diary note and hold its words as text.
- <span style="color:#D9660B">**Demonstrate**</span> how your saved diary owner name returns as a labelled value in your program.
- <span style="color:#D9660B">**Calculate**</span> the total spent from a saved table of 4 expenses.
- <span style="color:#D9660B">**Apply**</span> a ready-made Python tool to add today's date to a new expense.
- <span style="color:#D9660B">**Build**</span> a saved table with a heading row and your 4 expense records.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Read a text file. Import a module. Read a CSV file. Write a CSV file. Read a JSON file. Standard library modules.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your family writes each day's spending in a diary. Each evening, someone notes what you bought. The cost goes beside it. At month end, someone asks, "Where did the money go?" You open the diary and find every entry waiting. Values your program only holds disappear when it stops.

A <span style="color:#D9660B">**file**</span> means information saved under a name, so you can open it again later.

In this course, your programs will use saved files as the starting point for working with data.

> <span style="color:#2F7DDE">**Think about it:**</span> If you close your program tonight, how will it find today's expenses tomorrow?

---

### <span style="color:#2F7DDE">Household Expense Diary Puzzle</span>

Here are 4 entries from one family's diary.

| Date | Item | Amount (Rs) |
|:----:|:----:|:-----------:|
| 14 Dec | Milk | 60 |
| 15 Dec | Vegetables | 240 |
| 16 Dec | Electricity bill | 1200 |
| 17 Dec | Bus pass | 500 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Open the diary and see every entry without typing it again.
- Add a new expense and keep the older ones safe.
- Find the total spent without adding by hand.

Here is how it might start. You do not need to understand it yet.

```python
import csv
with open("expenses.csv", newline="") as diary:
    print(list(csv.reader(diary)))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How does your program know where one entry ends and the next begins?
> - What happens if the saved diary is missing from the folder?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Your saved table has a heading row: Date, Item, Amount. Should the total include it?**
Hint: Ask yourself whether a heading is money you spent.

**2. Every amount comes back from the diary as text. Can you add 60 and 240 right away?**
Hint: Recall what Python does when you join two words with a plus sign.

**3. You want to add one new expense. What could happen if you write over the whole diary?**
Hint: Picture tearing out the old pages before writing today's line.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you save a diary so your program can read it next month?**</span>
>
> What should each line hold so that the total comes out right?
