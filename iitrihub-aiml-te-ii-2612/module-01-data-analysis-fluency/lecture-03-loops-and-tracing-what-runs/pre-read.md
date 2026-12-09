## <span style="color:#2F7DDE">Loops and Tracing What Runs</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Loops and Tracing What Runs"]
  Q["<b>The Big Question</b><br/><i>How does a computer repeat the same steps and know when to stop?</i>"]
  CV["<b>Course use case</b><br/>A program checks each of 1,200 sales rows and flags every sale under Rs 100"]
  RL["<b>Real-world example</b><br/>Filling 5 water bottles from a tap before a trip"]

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

Have you ever wondered how you know when to close the tap while filling a row of bottles?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the missing step that leaves a tap running forever.
- <span style="color:#D9660B">**Predict**</span> whether a bottle gets filled, given its size and a full or empty tank.
- <span style="color:#D9660B">**Apply**</span> a skip rule for the cracked bottle and a stop rule for a tank that runs low.
- <span style="color:#D9660B">**Trace**</span> the water left in the tank after each of 5 bottles.
- <span style="color:#D9660B">**Write**</span> steps that visit bottles 1 to 5 in order, one bottle at a time.
- <span style="color:#D9660B">**Build**</span> steps that keep filling until the tank cannot cover the next bottle.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> For loop over a range or a string. While loop. Break and continue. Which branch runs (if/else). Tracing a loop. Infinite loop.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You line up 5 bottles for a trip. You fill the first one and move to the next. One bottle has a crack, so you leave it empty. When the tank runs dry, you stop.

Nobody gave you a separate instruction for each bottle. You repeated one routine and checked two rules each time. A <span style="color:#D9660B">**loop**</span> means steps that the computer repeats until a rule tells it to stop.

In this course, the same idea lets a program check 1,200 sales rows without writing 1,200 lines.

> <span style="color:#2F7DDE">**Think about it:**</span> What tells you to stop when the tank is empty?

---

### <span style="color:#2F7DDE">Water Bottle Puzzle</span>

Here are your bottles and a tank holding 10 litres.

| Bottle | Size (litres) | Cracked? |
|:------:|:-------------:|:--------:|
| 1 | 2 | No |
| 2 | 3 | No |
| 3 | 1 | Yes |
| 4 | 4 | No |
| 5 | 2 | No |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every bottle gets the same routine, one after another.
- The cracked bottle gets skipped.
- Filling stops once the tank cannot cover the next bottle.

Here is how it might start. You do not need to understand it yet.

```python
for bottle in range(1, 6):
    print("Filling bottle", bottle)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How would the computer remember how much water is left after each bottle?
> - What happens if nothing ever tells the tap to close?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. The tank holds 10 litres. After bottles 1 and 2, how much water is left?**
Hint: Take away one bottle size at a time.

**2. Bottle 3 is cracked. Which bottles get filled, and what happens to the litres?**
Hint: Decide yes or no for each bottle before you pour.

**3. Bottle 5 needs 2 litres but only 1 litre remains. What should you do?**
Hint: Compare the water left with the size you need.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you tell a computer what to repeat, what to skip and when to stop?**</span>
>
> What would go wrong if you forgot the stopping rule?
