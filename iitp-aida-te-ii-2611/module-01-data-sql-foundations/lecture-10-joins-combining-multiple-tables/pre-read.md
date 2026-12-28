## <span style="color:#2F7DDE">Joins: Combining Multiple Tables</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Joins: Combining Multiple Tables"]
  Q["<b>The Big Question</b><br/><i>How do you answer one question when the facts sit in three different lists?</i>"]
  CV["<b>Course use case</b><br/>Linking 120 online orders to 40 customers and 18 products to build one sales report"]
  RL["<b>Real-world example</b><br/>Matching a school trip student list with permission slips and trip details"]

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

Have you ever wondered how a teacher knows which of 30 students still has no signed permission slip?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Predict**</span> the number of lines in a combined list when one student sends 3 slips.
- <span style="color:#D9660B">**Use**</span> a shared number to match two lists and spot who has no match.
- <span style="color:#D9660B">**Compare**</span> four ways of matching two lists by who stays on the page.
- <span style="color:#D9660B">**Examine**</span> a map of the lists to see which columns a question needs.
- <span style="color:#D9660B">**Justify**</span> the matching method that fits a request, such as "show every student".
- <span style="color:#D9660B">**Write**</span> one request that pulls a student, a slip and a trip together.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Keys and INNER JOIN. LEFT RIGHT and FULL JOIN. Unmatched rows. Row count after a join. Join three tables. Choosing the join a reporting question needs. Reading the schema a question needs.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Ms. Rao is planning a school trip for Class 7. She holds three lists on her desk. One lists students, one lists slips, and one lists trips.

She flips between them and ticks names with a pencil. It takes 20 minutes.

A <span style="color:#D9660B">**join**</span> means linking rows from two tables by a column they share.

In this course, you will join tables so one query can answer questions that span 3 lists.

> <span style="color:#2F7DDE">**Think about it:**</span> What would Ms. Rao lose if she only looked at students who already have a slip?

---

### <span style="color:#2F7DDE">The School Trip Puzzle</span>

Here are four students and what their slips say. Each slip carries a trip code.

| Student | Slip number | Trip code |
|:-------:|:-----------:|:---------:|
| Asha | S-11 | Fort |
| Asha | S-14 | Zoo |
| Bilal | S-12 | Museum |
| Chitra | S-13 | Aquarium |
| Dev | none | none |

<span style="color:#D9660B">**What you want to happen:**</span>

- See each student next to their slips and the trip name.
- Find the students who have no slip.
- Keep every slip, even when its trip code is not on the trip list.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Asha has 2 slips. Will she take up 1 line or 2 in the combined list?
> - The trip list has no Aquarium. What should happen to Chitra's slip?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Ms. Rao has 30 students and 34 slips. What number of lines could the combined list have?**
Hint: One student can send more than one slip.

**2. Which students would vanish from the combined list if you kept only matched lines?**
Hint: Think about Dev in the table above.

**3. Which of the three lists must you open to find the trip name for one student?**
Hint: Follow the student to the slip, then the slip to the trip.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When two lists do not match perfectly, which lines do you keep?**</span>
>
> Who gets forgotten if you keep the wrong lines?
