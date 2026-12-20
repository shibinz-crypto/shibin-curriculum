## <span style="color:#2F7DDE">Relational Databases and SELECT Queries</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Relational Databases and SELECT Queries"]
  Q["<b>The Big Question</b><br/><i>How do you ask stored data for exactly what you need?</i>"]
  CV["<b>Course use case</b><br/>Picking the failed replies out of 5,000 saved chatbot replies"]
  RL["<b>Real-world example</b><br/>Finding books in a library register"]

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

Have you ever wondered how a librarian finds one book among hundreds of entries?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> how a register keeps each book on one line, under fixed headings.
- <span style="color:#D9660B">**Use**</span> a short typed request to show only the title and author of each book.
- <span style="color:#D9660B">**Determine**</span> which subjects the library holds, naming each subject only once.
- <span style="color:#D9660B">**Apply**</span> search rules on years, date ranges, a list of subjects or part of a title.
- <span style="color:#D9660B">**Build**</span> a search that joins two or more rules, such as the Stories subject and a year before 2015.
- <span style="color:#D9660B">**Write**</span> a request that orders books by subject A to Z, then newest year first.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Setting up DB Browser for SQLite, Tables rows and schema, SELECT, DISTINCT (unique values), WHERE.
> You will also meet AND OR and NOT, IN LIKE and date range (BETWEEN), ORDER BY.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You ask for a science book at school. The librarian opens a thick register. Her finger moves down page after page. You wait while she checks each line. Then you ask for the newest one, and she starts again.

A <span style="color:#D9660B">**relational database**</span> means an organised collection of data on a computer, kept in tables of rows and columns.

AI and data work often begins by pulling the right records from such tables.

> <span style="color:#2F7DDE">**Think about it:**</span> What would the librarian do if the register had 50,000 lines?

---

### <span style="color:#2F7DDE">The Library Register Puzzle</span>

Here are 5 lines from the register.

| Title | Author | Subject | Year | Added on |
|:-----:|:------:|:-------:|:----:|:--------:|
| The Night Sky | Meera Rao | Science | 2018 | 2026-01-12 |
| Rivers of India | Arjun Das | Geography | 2012 | 2026-03-05 |
| The Clever Parrot | Sana Ali | Stories | 2021 | 2026-06-18 |
| Stars and Planets | Kiran Shah | Science | 2015 | 2026-08-02 |
| Village Tales | Meera Rao | Stories | 2009 | 2026-10-25 |

<span style="color:#D9660B">**What you want to happen:**</span>

- See only the details you ask for.
- Find the books that match your rules.
- Get the list in the order you choose.

Here is how it might start. You do not need to understand it yet.

```sql
SELECT title, author
FROM books
WHERE subject = 'Science';
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How could you ask for books added between March and August?
> - If two books share a subject, which one should come first?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which Science books in the table have a year after 2015?**
Hint: Check both facts, and read "after" with care.

**2. Which different subjects appear in the table?**
Hint: Name each subject only once.

**3. You remember only the word "Star" from a title. How would you search?**
Hint: Match a part of the title.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can a few typed words find the right lines among thousands?**</span>
>
> What must you tell the computer so it does not show you the wrong books?
