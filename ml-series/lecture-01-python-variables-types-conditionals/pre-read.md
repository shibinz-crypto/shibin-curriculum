## <span style="color:#2F7DDE">Python Variables, Types &amp; Conditionals</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Python Variables, Types &amp; Conditionals"]
  Q["<b>The Big Question</b><br/><i>How can a few written lines make a choice for you?</i>"]
  CV["<b>Course use case</b><br/>Label a customer who used 42 GB this month as a heavy user"]
  RL["<b>Real-world example</b><br/>Choosing a mobile data plan that fits your budget and daily use"]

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

Have you ever wondered how a phone app picks a plan for you?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the type of value in Rs 299, 1.5 GB, "Daily" and a yes-or-no answer.
- <span style="color:#D9660B">**Predict**</span> which of 3 plans appears for a friend's data use.
- <span style="color:#D9660B">**Use**</span> clear names to store plan details, and run your first code.
- <span style="color:#D9660B">**Calculate**</span> the daily cost of a Rs 299 plan, even when the price arrives as text.
- <span style="color:#D9660B">**Write**</span> yes-or-no checks that test a plan's price and daily data together.
- <span style="color:#D9660B">**Design**</span> rules that suggest the Saver, Daily or Max plan.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Running cells in Colab, variables and naming, types int, float, str, bool. Arithmetic operators, type() to inspect, type conversion (int, float, str), comparison operators. Also if / elif / else, and / or / not, and predicting which branch runs.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your mobile data runs out at 7 in the evening, again. You compare 3 recharge plans in your head. The cheapest may run short, and the biggest costs more.

A computer needs a name for each number first. A <span style="color:#D9660B">**variable**</span> means a name that holds a value, so you can use it again.

This course uses such names and rules to work with data.

> <span style="color:#2F7DDE">**Think about it:**</span> What did you check first when you last chose a plan?

---

### <span style="color:#2F7DDE">The Data Plan Puzzle</span>

Here are 3 sample plans, each lasting 28 days.

| Plan | Price (Rs) | Data per day (GB) | Free calls |
|:----:|:----------:|:-----------------:|:----------:|
| Saver | 199 | 1.0 | No |
| Daily | 299 | 1.5 | Yes |
| Max | 449 | 2.5 | Yes |

<span style="color:#D9660B">**What you want to happen:**</span>

- You store your budget and data need once.
- The computer checks each plan against both.
- It shows a suitable plan and its daily cost.

Here is how it might start. You do not need to understand it yet.

```python
plan_price = "299"
budget = 350
print(int(plan_price) <= budget)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might the quotation marks around 299 matter to a computer?
> - What do you expect the last line to show on the screen?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. The Daily plan costs Rs 299 for 28 days. What does one day cost?**
Hint: Share the price across the days.

**2. You need at least 1.5 GB a day and can pay up to Rs 350. Which plans pass?**
Hint: Test each row against both limits.

**3. Rule one offers Saver for needs up to 1 GB. Rule two offers Daily for needs up to 1.5 GB. You need 1 GB. Which plan should appear?**
Hint: Read from the top and decide when to stop.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you explain your plan choice so a computer could follow it?**</span>
>
> Which check would you put first, and what happens if you swap the order?
