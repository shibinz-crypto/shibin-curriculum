## <span style="color:#2F7DDE">Strings, Lists &amp; Dictionaries</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Strings, Lists &amp; Dictionaries"]
  Q["<b>The Big Question</b><br/><i>How can messy typed entries become details you can find again?</i>"]
  CV["<b>Course use case</b><br/>Clean 500 customer city names so PUNE and pune count as one city"]
  RL["<b>Real-world example</b><br/>Keeping the visitor register at a housing society gate"]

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

Have you ever wondered how a guard could find one visitor among a full day of entries?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Apply**</span> cleaning steps that turn "  ASHA rao. " into two tidy words, "asha" and "rao".
- <span style="color:#D9660B">**Use**</span> positions to pick the block letter from "B-204", or the first 2 visitors.
- <span style="color:#D9660B">**Demonstrate**</span> how to keep visitor names in order, read any one, and include a new arrival.
- <span style="color:#D9660B">**Solve**</span> a register change by finding Asha's flat, then recording and correcting her exit time.
- <span style="color:#D9660B">**Build**</span> a register of 4 visitor entries, and read one detail from any entry.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> String methods (strip, lower, replace, split). Slicing for text and lists. Cleaning a messy text value. Lists (create, index, append). Dictionaries (keys, values, add, update). List of dictionaries as records.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You reach a friend's housing society, and the guard opens a thick register. You write your name, the flat number and your entry time. The next visitor writes in capital letters, with extra spaces. Later, a resident asks who came to flat B-204. The guard turns page after page to find the answer.

A <span style="color:#D9660B">**record**</span> means all the details about one visitor, kept together.

In this course, you will prepare typed data like this before you study it.

> <span style="color:#2F7DDE">**Think about it:**</span> What would make one visitor's details quick to find?

---

### <span style="color:#2F7DDE">The Visitor Register Puzzle</span>

Here are 4 entries, copied exactly as visitors wrote them.

| Visitor name | Flat | Purpose | Entry time |
|:------------:|:----:|:-------:|:----------:|
| `"  ASHA rao. "` | B-204 | Guest | 10:05 |
| `"Ravi Kumar"` | C-310 | Delivery | 10:20 |
| `"meena IYER"` | A-102 | Repair | 10:45 |
| `"  farhan ali"` | B-204 | Guest | 11:10 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every name follows the same writing style.
- Each visitor's details stay together.
- A new arrival joins the register without rewriting the older entries.

Here is how it might start. You do not need to understand it yet.

```python
visitor = "  ASHA rao. "
clean_name = visitor.strip().lower().replace(".", "")
print(clean_name)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might a computer treat "Asha Rao" and "asha rao" as different names?
> - What do you expect the last line to show on the screen?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which names in the table need fixing before you compare them?**
Hint: Look at capital letters, spaces and dots.

**2. In "C-310", which characters show the block, and which show the flat?**
Hint: Count every character, including the dash.

**3. Ravi leaves at 10:35. Where would you write this in the register?**
Hint: Find the person first, then choose the detail.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you arrange a day's visitors so a computer can find any one detail?**</span>
>
> Would you search by position in the line, or by a label such as "flat"?
