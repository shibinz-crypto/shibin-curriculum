## <span style="color:#2F7DDE">Dictionaries and JSON with Tuples and Sets</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Dictionaries and JSON with Tuples and Sets"]
  Q["<b>The Big Question</b><br/><i>How can a name pull up its details, even when one is missing?</i>"]
  CV["<b>Course use case</b><br/>A shop app looks up order 1042, which has no delivery date yet"]
  RL["<b>Real-world example</b><br/>Finding a friend's details in your phone contact list"]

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

Have you ever wondered how your phone shows Asha's details the moment you tap her name?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Classify**</span> the values in a saved contact record as text, number or empty.
- <span style="color:#D9660B">**Use**</span> a backup reply such as "Not saved" when a name is missing.
- <span style="color:#D9660B">**Determine**</span> with a one-line check whether "Ravi" is in a list or contact book.
- <span style="color:#D9660B">**Write**</span> a fixed pair for Asha's name and city, then split it into 2 named values.
- <span style="color:#D9660B">**Build**</span> a copy of your recent calls where each name appears only once.
- <span style="color:#D9660B">**Design**</span> a contact book of 4 friends, where each name leads to that friend's city.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Dictionary (key and value). Safe lookup with get. Search with in. Tuple and unpacking. Set (remove duplicates). JSON as a dictionary (null becomes None: no value).
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You want to wish Asha on her birthday. You open your contacts and tap her name. Her city and birthday month appear at once. You did not read every contact from the top. Later, your recent calls show Asha's name 3 times in a row.

A <span style="color:#D9660B">**dictionary**</span> means a group of pairs, where a key (the label) leads to a value (the detail).

In this course, you will handle records like shop orders, where each label leads to one detail.

> <span style="color:#2F7DDE">**Think about it:**</span> What should your phone say when you search for a name you never saved?

---

### <span style="color:#2F7DDE">Phone Contact List Puzzle</span>

Here are 4 friends saved in a contact list.

| Name | City | Birthday month |
|:----:|:----:|:--------------:|
| Asha | Pune | May |
| Ravi | Jaipur | Not filled |
| Meera | Indore | August |
| Kabir | Surat | March |

<span style="color:#D9660B">**What you want to happen:**</span>

- Type a name and see that friend's city.
- Get a calm reply for a name that is not saved.
- See each caller once in your recent calls.

Here is how it might start. You do not need to understand it yet.

```python
contacts = {"Asha": "Pune", "Ravi": "Jaipur"}
print(contacts["Asha"])
print(contacts.get("Neha", "Not saved"))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How does the computer know which city belongs to Asha?
> - What should it store for Ravi's empty birthday month?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. You save a new city under Asha's name. Should your phone keep both cities?**
Hint: Picture tapping her name and expecting one answer.

**2. Your recent calls read Asha, Ravi, Asha, Meera, Asha. Which names remain without repeats?**
Hint: Cross out each name you have already counted.

**3. Is an empty birthday month the same as the words "Not filled" typed by hand?**
Hint: Think about a blank box on a form and a box with writing in it.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you store contacts so that a name takes you straight to its details?**</span>
>
> What should happen when the name, or one of its details, is not there?
