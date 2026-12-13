## <span style="color:#2F7DDE">Lists and String Handling</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Lists and String Handling"]
  Q["<b>The Big Question</b><br/><i>How can one name hold a full bag of items and still find each one?</i>"]
  CV["<b>Course use case</b><br/>Cleaning 500 typed city names so each city is counted once"]
  RL["<b>Real-world example</b><br/>Packing a bag for a 3-day trip to Goa"]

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

Have you ever wondered how you can check a packed bag without emptying it?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Calculate**</span> the place number for each of your 5 noted items, from front or back.
- <span style="color:#D9660B">**Determine**</span> which items you get when you pick a part, such as every second one.
- <span style="color:#D9660B">**Use**</span> two different ways to add a cap, or a pouch of items, at the end.
- <span style="color:#D9660B">**Apply**</span> A-to-Z or Z-to-A order to your item names.
- <span style="color:#D9660B">**Demonstrate**</span> how to pull the first 3 letters out of a luggage tag.
- <span style="color:#D9660B">**Solve**</span> a messy tag problem by fixing capital letters and extra spaces.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> List and indexing (looping over a list), List slicing, Append and extend, Sort a list, String slicing, String methods.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

It is the night before your trip to Goa. You pack a shirt, then a towel, then a charger. Later, you cannot remember what went in first. You also want to add a cap without unpacking everything. A written record of your bag, in order, would help.

In Python, a <span style="color:#D9660B">**list**</span> means a group of items kept in order under one name.

In this course, you will use it to hold and tidy data, such as city names typed by customers.

> <span style="color:#2F7DDE">**Think about it:**</span> If your record keeps the packing order, what questions can it answer for you?

---

### <span style="color:#2F7DDE">The Trip Bag Puzzle</span>

Here is your bag, in packing order. Your luggage tag reads `"  meera, PUNE "`, spaces included.

| Packed | Item |
|:------:|:----:|
| First | shirt |
| Second | towel |
| Third | charger |
| Fourth | toothbrush |
| Fifth | sandals |

<span style="color:#D9660B">**What you want to happen:**</span>

- Call out every item, one by one, before you zip the bag.
- Find the last item without counting from the start.
- Print a neat tag with no extra spaces.

Here is how it might start. You do not need to understand it yet.

```python
bag = ["shirt", "towel", "charger", "toothbrush", "sandals"]
tag = "  meera, PUNE "
print(bag[-1], tag.strip().title())
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might a minus sign help you find an item?
> - How could one short line change the look of a tag?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which item is second when you count from the back of your bag?**
Hint: Start at the item you packed last and move one step backwards.

**2. You add a pouch holding soap and a comb. Is that one new item or two?**
Hint: Picture the pouch staying closed, then picture emptying it into the bag.

**3. One tag says "PUNE " and another says "pune". Would a computer call them equal?**
Hint: Compare them one character at a time, including spaces.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can a program find the item you want when you know only its place?**</span>
>
> What would change if you put your bag in A-to-Z order first?
