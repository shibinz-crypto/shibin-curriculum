## <span style="color:#2F7DDE">Functions for Reusable Code and Reading Classes</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Functions for Reusable Code and Reading Classes"]
  Q["<b>The Big Question</b><br/><i>How can you write a set of steps once and use it again and again?</i>"]
  CV["<b>Course use case</b><br/>A price helper that adds 18 percent tax to each of 3 orders in a sales table"]
  RL["<b>Real-world example</b><br/>Making tea for different friends from one recipe"]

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

Have you ever wondered how you can make tea for four friends without inventing the recipe four times?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> how one recipe card differs from the 3 cups of tea made from it.
- <span style="color:#D9660B">**Describe**</span> why the water you measure inside the recipe is hidden from the rest of the kitchen.
- <span style="color:#D9660B">**Use**</span> a recipe by giving the cups and sugar spoons by position and then by name.
- <span style="color:#D9660B">**Demonstrate**</span> how a recipe picks 1 spoon of sugar when you give no amount.
- <span style="color:#D9660B">**Write**</span> a recipe that takes 3 cups and hands back 450 ml of water.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Function with def and return, Positional and keyword arguments, Default values, Variable scope, Reading a class: class and instance.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Asha wants tea. Ravi joins her, then Meena and Imran. Each friend wants different cups and sugar.

Asha keeps one recipe and changes the amounts.

A <span style="color:#D9660B">**function**</span> means a named block of steps that you write once and run whenever you need it.

In this course, you will use functions to keep your data code short and tidy.

> <span style="color:#2F7DDE">**Think about it:**</span> What would your kitchen look like if every cup needed its own new recipe?

---

### <span style="color:#2F7DDE">The Tea Stall Puzzle</span>

Asha runs a small tea stall. Here are today's four orders.

| Friend | Cups | Sugar spoons |
|:------:|:----:|:------------:|
| Asha | 2 | 1 |
| Ravi | 3 | 0 |
| Meena | 1 | 2 |
| Imran | 4 | 1 |

<span style="color:#D9660B">**What you want to happen:**</span>

- You write the recipe once and reuse it for all 4 friends.
- You can name the amounts in any order, such as sugar first.
- A friend who gives no sugar amount still gets a standard cup.

Here is how it might start. You do not need to understand it yet.

```python
def tea_water(cups, ml_per_cup=150):
    return cups * ml_per_cup
print(tea_water(3))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Where does the number 450 come from when you run the last line?
> - Could you peek at the water amount from outside the recipe?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Imran wants 4 cups. How much water does the stall need if each cup takes 150 ml?**
Hint: Multiply the cups by the water for one cup.

**2. Asha writes her recipe card once. Is the card a cup of tea, or something that makes cups?**
Hint: Think about whether you can drink a card.

**3. Meena writes "1 cup, 2 spoons" on a note. Would the order of those two numbers matter?**
Hint: Picture the note without its labels.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can one recipe serve Asha, Ravi, Meena and Imran with different amounts?**</span>
>
> What does the recipe hand back when the tea is ready?
