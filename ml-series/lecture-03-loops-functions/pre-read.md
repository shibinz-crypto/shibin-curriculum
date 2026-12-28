## <span style="color:#2F7DDE">Loops &amp; Functions</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Loops &amp; Functions"]
  Q["<b>The Big Question</b><br/><i>How can one instruction be repeated for every record without writing it again and again?</i>"]
  CV["<b>Course use case</b><br/>Count the customers over age 30 among 500 records and total their spending"]
  RL["<b>Real-world example</b><br/>Stamping a stack of admission forms at a college office"]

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

Have you ever wondered how a clerk can stamp 200 forms without thinking again about each step?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Apply**</span> one stamping step to each of 4 forms, so you never write it 4 times.
- <span style="color:#D9660B">**Use**</span> a stack of form records to read the fee written on every form.
- <span style="color:#D9660B">**Calculate**</span> the count and total fee of complete forms, and pick out their numbers.
- <span style="color:#D9660B">**Write**</span> a reusable stamp rule that takes one form and hands back a verdict.
- <span style="color:#D9660B">**Build**</span> a routine that runs your stamp rule on every form in the stack.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> for loops over range and lists. Looping over a list of dictionaries. if inside a loop (count, total, pick items). def, parameters and return. Using a function inside a loop.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Picture a college office on the last day of admissions. A stack of 200 forms sits on the desk. The clerk checks the fee box on a form and stamps it. The steps never change. Only the form changes.

A <span style="color:#D9660B">**loop**</span> means a set of steps that repeats once for each item in a group.

In this course, you will use this idea to count and total across hundreds of records.

> <span style="color:#2F7DDE">**Think about it:**</span> What would the clerk need to write down to avoid repeating the same instructions 200 times?

---

### <span style="color:#2F7DDE">The Admission Forms Puzzle</span>

Here are 4 forms from the top of the stack.

| Form number | Course | Fee | Documents complete |
|:-----------:|:------:|:---:|:------------------:|
| 101 | BSc | 500 | Yes |
| 102 | BCom | 750 | No |
| 103 | BA | 500 | Yes |
| 104 | BSc | 600 | Yes |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every form gets looked at once.
- Only complete forms get counted and added to the fee total.
- The stamp rule is written once and used on each form.

Here is how it might start with the first 3 forms. You do not need to understand it yet.

```python
forms = [{"id": 101, "fee": 500}, {"id": 102, "fee": 750}, {"id": 103, "fee": 500}]
for form in forms:
    print(form["id"])
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - What do you expect the screen to show?
> - How would the program skip form 102 because its documents are missing?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. How often must the clerk repeat the stamping step for the 4 forms above?**
Hint: Count the rows in the table.

**2. Which forms count as complete, and what do their fees add up to?**
Hint: Ignore any form with "No" in the last column.

**3. If a fifth form arrives, which parts of your instructions need to change?**
Hint: Think about the steps and about the stack.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you teach a helper to handle a stack of any size using one set of instructions?**</span>
>
> Which part of the instructions would you give a name so you can reuse it?
