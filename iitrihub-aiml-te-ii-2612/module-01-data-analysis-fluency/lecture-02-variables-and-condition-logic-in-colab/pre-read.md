## <span style="color:#2F7DDE">Variables and Condition Logic in Colab</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Variables and Condition Logic in Colab"]
  Q["<b>The Big Question</b><br/><i>How can a computer remember your numbers and make a choice with them?</i>"]
  CV["<b>Course use case</b><br/>A test score saved as the text '82' becomes a number and gets a Pass label"]
  RL["<b>Real-world example</b><br/>Checking a grocery shopping list against a Rs 500 budget"]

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

Have you ever wondered how a billing screen adds up your shopping in a moment?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Classify**</span> list entries such as "Rice", 4, 7.50 and True by kind.
- <span style="color:#D9660B">**Demonstrate**</span> running steps that save prices under clear names, apart from written notes.
- <span style="color:#D9660B">**Use**</span> a change of kind to add a price typed as "45" to your total.
- <span style="color:#D9660B">**Calculate**</span> your bill, plus the full milk packets and leftover money from Rs 100.
- <span style="color:#D9660B">**Apply**</span> a three-way rule for money that is spare, exact or short.
- <span style="color:#D9660B">**Build**</span> true-or-false checks, such as "total within Rs 500 and rice included".

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Running a Colab cell, notebook habits (markdown notes, Restart and run all).
> Variables (print shows a value), data types, type conversion, arithmetic operators.
> Comparison and logical operators, if/else (elif for more branches).
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You enter a grocery shop with Rs 500. You add prices while filling your bag. One price is higher than expected. You add everything again. At the counter, you decide what goes back.

A <span style="color:#D9660B">**variable**</span> means a name that stores a value, so you can use that value again.

In this course, you will write instructions so a computer tracks numbers and applies your rules.

> <span style="color:#2F7DDE">**Think about it:**</span> If one price changes, which of your other numbers must change too?

---

### <span style="color:#2F7DDE">Grocery Budget Puzzle</span>

Here is your shopping list for today.

| Item | Price for one (Rs) | Quantity | Needed today? |
|:----:|:------------------:|:--------:|:-------------:|
| Rice bag | 240 | 1 | Yes |
| Milk packet | 30 | 4 | Yes |
| Egg | 7 | 12 | Yes |
| Soap | 45 | 2 | No |

<span style="color:#D9660B">**What you want to happen:**</span>

- The total updates when you change a price or a quantity.
- You get a clear warning when the bill crosses Rs 500.
- You see which item can wait for another day.

Here is how it might start. You do not need to understand it yet.

```python
budget = 500
rice_price = 240
print(budget - rice_price)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How would the computer know that 30 belongs to milk and not to eggs?
> - What should happen if the bill is exactly Rs 500?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. With Rs 100, what number of full Rs 30 milk packets fit? What remains?**
Hint: Add one packet price at a time without passing Rs 100.

**2. A message shows the soap price as "45", in quotes. Is that the number 45?**
Hint: Compare written characters with an amount you can add.

**3. You buy sweets only if money remains and you have every needed item. How do you check?**
Hint: Count the "yes" answers you need before buying.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you turn your own shopping rule into steps a computer can follow?**</span>
>
> What would you want it to do when the money runs short?

---

### <span style="color:#2F7DDE">Set Up Before the Session</span>

> <span style="color:#2F7DDE">**Do this before the session starts.**</span> You will write and run code in Google Colab, a free tool that works in your web browser. You do not need to install anything. Here is the detailed documentation for the setup: [Google Colab setup guide](https://coding-platform.s3.amazonaws.com/dev/lms/tickets/38ff8c80-3f74-4879-a534-ad37df6af001/vU3paNCNHyCzrLmu.pdf)
