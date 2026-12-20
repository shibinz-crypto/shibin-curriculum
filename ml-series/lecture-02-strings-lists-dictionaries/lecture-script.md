# <font color='#1d4ed8'>Lecture Script: Strings, Lists & Dictionaries</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Clean what people type | Clean a messy text value using strip, lower, replace and split | 32 |
| 2 | Take pieces and keep lists | Take part of a text or a list using slicing<br>Create a list, read items by index and add items with append | 33 |
| 3 | Build one member's record | Look up, add and update values in a dictionary using its keys | 23 |
| 4 | Hold many records | Store several records as a list of dictionaries and read a value from one record | 20 |
| — | Closing: Outcome & Summary | | 12 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: give the cleaning chain and positions that start at 0 the most time; let everyone run every cell.
> If time is short, show the `keys()` and `values()` cell yourself instead of having learners type it.

---

## <font color='blue'>Scenario</font>

Picture a Cult.fit-style gym where new members fill in a sign-up form at the front desk. The form accepts whatever is typed.

| Field | What one form received | What the record should hold |
|:--|:--|:--|
| Name | `"  ASHA   verma "` | `"asha verma"` |
| City | `"Bangalore "` | `"bengaluru"` |
| Plan | `"  Gold-Plan "` | `"gold"` |
| Months | `"3"` | `3` |

| Plan | Fee per month | Includes group classes |
|:--|:-:|:-:|
| gold | Rs 1,800 | yes |
| silver | Rs 1,200 | no |
| basic | Rs 800 | no |

> <font color="red">**🎯 Instructor Note**</font> The company is only the setting: the people, plans and fees are invented for teaching, and we make no claim about it.
> The 120 sign-ups are in `data/gym_signups.csv`; learners type the few values they need. Outputs were checked with Python 3.12.

---

## <font color='blue'>Problem Statement</font>

The desk's program reads the plan. If it equals `"gold"`, it charges the Gold fee; if it equals `"silver"`, the Silver fee; for anything else, the Basic fee.

Asha pays for Gold, but her form says `"  Gold-Plan "`. The program records her as Basic. A week later she is turned away from a group class she wanted, and the gym's books show the wrong money.

> <font color='purple'>**How do we turn a messy sign-up form into a clean record that we can look up and trust?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The form received `"GOLD "`. Is `plan == "gold"` True or False?" Give learners 30 seconds to respond in chat.
> Do not reveal the answer yet; it is revealed in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep writing Python in Google Colab.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `strip()`, `lower()`, `replace()`, `split()` | tidy a piece of text |
| 2 | `[ ]`, `[start:stop]`, lists, `append()` | take pieces and keep values in order |
| 3 | dictionaries, `keys()`, `values()` | keep values under names |
| 4 | a list of dictionaries | keep many records together |

---

## <font color='blue'>How: Walking Through the Gym Sign-up</font>

```mermaid
flowchart LR
    A["Topic 1<br>Clean the text"] --> B["Topic 2<br>Slices and lists"]
    B --> C["Topic 3<br>One record"]
    C --> D["Topic 4<br>Many records"]
    D --> E["Closing<br>Asha's correct record"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Clean What People Type</font> `32 min`

Last session you stored values in variables and let `if` / `elif` / `else` choose a path. Today's path goes wrong because of the text that goes into it.

> <font color='purple'>**Why does the program not see Gold in Asha's form?**</font>

### <font color='green'>Example: compare the text as it was typed</font>

> <font color='purple'>**Is `"  Gold-Plan "` equal to `"gold"`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `False`, then the Basic message. Ask learners to name every difference between the two texts.

```python
plan_typed = "  Gold-Plan "
print(plan_typed == "gold")
if plan_typed == "gold":
    print("Gold fee")
else:
    print("Basic fee")
```

**Output**

```
False
Basic fee
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** stores the text exactly as typed, spaces and all.
- **Line 2** compares it with `"gold"`.
- **Lines 3 to 6** choose a fee from that comparison.

> <font color='green'>**Result**</font> Two texts are equal only when every character matches. Spaces, capital letters and extra words all count.

The same problem runs through the whole form. The 120 sign-ups hold 24 different plan texts, one of them empty, for only three plans.

<p align="center"><img src="images/01_plans_as_typed.png" alt="Bar chart of the 24 different plan texts typed in 120 sign-ups, such as silver, Silver, SILVER and Gold-Plan, each shown with its quotes and spaces" width="900"></p>

### <font color='green'>Extending it: strip() removes outer spaces</font>

> <font color='purple'>**What changes if we remove the spaces at the two ends?**</font>

A **method** is an action that a value can do. We write the value, a dot, the method name and brackets.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Gold-Plan`, then the original with its spaces. Common wrong guess: `plan_typed` has changed too.

```python
print(plan_typed.strip())
print(plan_typed)
```

**Output**

```
Gold-Plan
  Gold-Plan 
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `strip()` gives a copy without the spaces at the start and the end.
- **Line 2** shows that the stored text is unchanged.

> <font color='green'>**Result**</font> A text method gives back a **new** text. To keep it, store it under a name.

### <font color='green'>Extending it: lower() makes all letters small</font>

> <font color='purple'>**How do we stop capital letters from mattering?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `gold-plan`, then `gold`. The methods run from left to right.

```python
print(plan_typed.strip().lower())
print("GOLD ".strip().lower())
```

**Output**

```
gold-plan
gold
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** strips first, then `lower()` works on the stripped copy. Joining methods like this is called **chaining**.
- **Line 2** shows that methods also work on text written inside quotes.

> <font color='green'>**Result**</font> `"GOLD "` is now clean. Asha's text still has `-plan` in it.

### <font color='green'>Extending it: replace() swaps or removes text</font>

> <font color='purple'>**How do we get rid of `-plan`?**</font>

`replace(old, new)` swaps every `old` for `new`. An empty text `""` as `new` removes it.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask what line 2 leaves behind. Expected: `gold ` with a space at the end, so line 3 strips again.

```python
plan = plan_typed.strip().lower().replace("-", " ")
plan = plan.replace("plan", "")
plan = plan.strip()
print(plan)
print(plan == "gold")
```

**Output**

```
gold
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** strips, lowers and turns the hyphen into a space.
- **Line 2** removes the word `plan`.
- **Line 3** removes the space that was left behind.
- **Lines 4 and 5** show the clean value and test it.

> <font color='green'>**Result**</font> Asha's plan is now `gold`, and the program can see it.

<p align="center"><img src="images/02_plans_cleaned.png" alt="After cleaning, the 120 sign-ups are 29 gold, 39 silver, 51 basic and 1 with the plan left empty" width="900"></p>

The same recipe turns the 24 texts into three plans, plus one form where the plan was left empty.

### <font color='green'>Extending it: replace() fixes an old city name</font>

> <font color='purple'>**Some people type Bangalore and others Bengaluru. How do we store one spelling?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `bengaluru`. Then ask why `lower()` must come before `replace()`: replace matches capitals exactly.

```python
city = "Bangalore ".strip().lower()
city = city.replace("bangalore", "bengaluru")
print(city)
```

**Output**

```
bengaluru
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** tidies the typed city.
- **Lines 2 and 3** swap the old name for the new one and show it.

> <font color='green'>**Result**</font> One city, one spelling.

### <font color='green'>Extending it: split() cuts a text into pieces</font>

> <font color='purple'>**Asha's name has extra spaces in the middle. `strip()` only works at the ends, so what now?**</font>

`split()` cuts a text at the spaces and gives back a **list**: several values in order, shown in square brackets.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: two pieces for the name, three for the comma line. With nothing in the brackets, many spaces count as one cut.

```python
print("  ASHA   verma ".lower().split())
print("gold,pune,3".split(","))
```

**Output**

```
['asha', 'verma']
['gold', 'pune', '3']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** lowers the name and cuts it at the spaces; no spaces are left over.
- **Line 2** `split(",")` cuts at each comma instead.

> <font color='green'>**Result**</font> `split()` separates the words of a name, or the fields of a line.

> <font color='#b45309'>**Common mistake**</font> `replace(",", "")` removes commas, but `split(",")` cuts at them. A number typed as `2,500` needs `replace`, then `int()`.

### <font color='purple'>Quiz 1</font>

**Question:** What does this cell show?

```
city = "  Pune "
city.strip().lower()
print(city == "pune")
```

**Options:**
- A) `True`
- B) `False`
- C) `pune`
- D) An error

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the cleaned copy was never stored.
- **B)** Correct: `city` still has its spaces and capital P.
- **C)** Wrong: the cell prints a comparison, which is `True` or `False`.
- **D)** Wrong: calling a method without storing the result is allowed.

---

## <font color='blue'>Topic 2: Take Pieces and Keep Lists</font> `33 min`

> <font color='purple'>**The text is clean. Asha's member id is `GM-BLR-0147`. How do we take only the city code from it?**</font>

### <font color='green'>Example: one character at a time</font>

> <font color='purple'>**Which character sits at which position?**</font>

Each character has a position number, called its **index**. Counting starts at $0$ from the left, and at $-1$ from the right.

<p align="center"><img src="images/03_slice_positions.png" alt="The member id GM-BLR-0147 with positions 0 to 10 from the left and -11 to -1 from the right; the slices 0:2, 3:6 and -4: are marked" width="900"></p>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `G`, `M`, `7`. Common wrong guess: index 1 gives `G`.

```python
member_id = "GM-BLR-0147"
print(member_id[0])
print(member_id[1])
print(member_id[-1])
```

**Output**

```
G
M
7
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** stores the id.
- **Lines 2 to 4** read the first, second and last characters.

> <font color='green'>**Result**</font> Square brackets after a text pick one character by its index.

### <font color='green'>Extending it: slicing takes a run of characters</font>

> <font color='purple'>**How do we take `GM`, `BLR` and `0147`?**</font>

A **slice** `[start:stop]` takes from `start` up to, but **not including**, `stop`. Leave one side empty to go to that end.

$$\boxed{\text{number of characters}=\text{stop}-\text{start}}$$

This rule holds when both numbers are positions from the left, inside the text.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners write three answers first. Give learners 30 seconds to respond in chat. Expected: `GM`, `BLR`, `0147`.

```python
print(member_id[0:2])
print(member_id[3:6])
print(member_id[-4:])
```

**Output**

```
GM
BLR
0147
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** takes positions 0 and 1.
- **Line 2** takes positions 3, 4 and 5.
- **Line 3** takes the last four characters.

> <font color='green'>**Result**</font> Asha signed up in `BLR`. The stop position is left out, so `3:6` gives three characters.

### <font color='green'>Extending it: make a list and read it</font>

> <font color='purple'>**The gym's classes are several values. How do we keep them together, in order?**</font>

A **list** is written in square brackets, with commas between the items. Its index also starts at $0$.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `yoga`, `strength`, `['asha', 'verma']`, `asha`. The split result is a list like any other.

```python
classes = ["yoga", "zumba", "strength"]
print(classes[0])
print(classes[-1])
name_parts = "  ASHA   verma ".lower().split()
print(name_parts)
print(name_parts[0])
```

**Output**

```
yoga
strength
['asha', 'verma']
asha
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 3** create a list and read its first and last items.
- **Lines 4 to 6** read the first name out of the list that `split()` made.

> <font color='green'>**Result**</font> A list keeps items in order, and an index picks one.

### <font color='green'>Extending it: append adds to the end</font>

> <font color='purple'>**The gym starts a cycling class. How do we add it?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: four items with `cycling` last. Warn learners: running this cell twice adds it twice.

```python
classes.append("cycling")
print(classes)
print(classes[3])
```

**Output**

```
['yoga', 'zumba', 'strength', 'cycling']
cycling
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `append()` adds one item to the end of the same list.
- **Lines 2 and 3** show the list and its new fourth item.

> <font color='green'>**Result**</font> Unlike the text methods, `append()` changes the list itself.

> <font color='#b45309'>**Common mistake**</font> `classes = classes.append("cycling")` loses the list: `append()` gives back `None`, Python's word for "no value".

<p align="center"><img src="images/04_list_positions.png" alt="The classes list with yoga, zumba, strength and cycling at positions 0 to 3 from the left and -4 to -1 from the right" width="900"></p>

### <font color='green'>Extending it: slice a list</font>

> <font color='purple'>**How do we get the first two classes, or the last two?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: two lists of two items. A slice of a list is a new list.

```python
print(classes[0:2])
print(classes[-2:])
```

**Output**

```
['yoga', 'zumba']
['strength', 'cycling']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** takes positions 0 and 1.
- **Line 2** takes the last two items.

> <font color='green'>**Result**</font> Slicing works the same way on text and lists.

### <font color='green'>Extending it: an index that does not exist</font>

> <font color='purple'>**There are four classes. What is at index 4?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error, because the last index is 3. Colab shows a longer message; read its last line.

```python
print(classes[4])
```

**Output**

```
IndexError: list index out of range
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** asks for a fifth item in a list of four.

> <font color='green'>**Result**</font> With $n$ items, the indexes run from $0$ to $n-1$.

### <font color='purple'>Quiz 2</font>

**Question:** What does this cell show?

```
days = ["mon", "tue", "wed", "thu"]
days.append("fri")
print(days[1:3])
```

**Options:**
- A) `['mon', 'tue', 'wed']`
- B) `['tue', 'wed', 'thu']`
- C) `['tue', 'wed']`
- D) `['mon', 'tue']`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: index 0 is `mon`, and the slice starts at 1.
- **B)** Wrong: `thu` is at index 3, the stop, which is left out.
- **C)** Correct: the slice takes indexes 1 and 2.
- **D)** Wrong: that is `days[0:2]`.

---

## <font color='blue'>Topic 3: Build One Member's Record</font> `23 min`

> <font color='purple'>**We can clean a name, a city and a plan. How do we keep them together so nobody has to remember that position 2 means the plan?**</font>

### <font color='green'>Example: a record with named values</font>

> <font color='purple'>**How do we ask for Asha's plan by name?**</font>

A **dictionary** is written in curly brackets. Each entry is a **key** (the name), a colon and its **value**.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `gold`, then `3`. The key goes inside square brackets, in quotes.

```python
member = {"id": member_id, "name": "asha verma",
          "city": city, "plan": plan, "months": 3}
print(member["plan"])
print(member["months"])
```

**Output**

```
gold
3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** build the record, reusing the id and the cleaned city and plan.
- **Lines 3 and 4** look up two values by their keys.

> <font color='green'>**Result**</font> We look up a value by its key, not by a position.

### <font color='green'>Extending it: add a key, update a value</font>

> <font color='purple'>**Asha's record needs a fee, and she now wants 6 months. How do we change it?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask which line adds and which updates. Expected: the same form of line does both; the key decides.

```python
member["fee"] = 1800
member["months"] = 6
print(member)
```

**Output**

```
{'id': 'GM-BLR-0147', 'name': 'asha verma', 'city': 'bengaluru', 'plan': 'gold', 'months': 6, 'fee': 1800}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `fee` is a new key, so it is **added**.
- **Line 2** `months` already exists, so its value is **updated**.
- **Line 3** shows the whole record.

> <font color='green'>**Result**</font> A key appears only once in a dictionary. Assigning to it again replaces its value.

### <font color='green'>Extending it: see all the keys and values</font>

> <font color='purple'>**What fields does this record have?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: six keys, then six values in the same order. The `dict_keys` wrapper is normal.

```python
print(member.keys())
print(member.values())
```

**Output**

```
dict_keys(['id', 'name', 'city', 'plan', 'months', 'fee'])
dict_values(['GM-BLR-0147', 'asha verma', 'bengaluru', 'gold', 6, 1800])
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `keys()` shows the field names.
- **Line 2** `values()` shows what is stored under them.

> <font color='green'>**Result**</font> Check the keys when you are unsure what a record holds.

### <font color='green'>Extending it: a key that is not there</font>

> <font color='purple'>**What if we ask for `Plan` with a capital P?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a `KeyError`. Keys must match exactly, like the texts in the first topic.

```python
print(member["Plan"])
```

**Output**

```
KeyError: 'Plan'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** asks for a key that the record does not have.

> <font color='green'>**Result**</font> A `KeyError` names the missing key. Writing `member["Plan"] = "silver"` would not fail: it would quietly add a second field.

### <font color='purple'>Quiz 3</font>

**Question:** What does this cell show?

```
item = {"name": "mat", "price": 500}
item["price"] = item["price"] + 50
item["stock"] = 4
print(item["price"], item["stock"])
```

**Options:**
- A) `550 4`
- B) `500 4`
- C) `50 4`
- D) A `KeyError`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: the price is updated to 550 and `stock` is added.
- **B)** Wrong: line 2 replaces the old price.
- **C)** Wrong: the new price is the old price plus 50.
- **D)** Wrong: assigning to a new key adds it.

---

## <font color='blue'>Topic 4: Hold Many Records</font> `20 min`

> <font color='purple'>**One record holds Asha. The desk has many members. Where do all the records go?**</font>

### <font color='green'>Example: a list of dictionaries</font>

> <font color='purple'>**How do we read one value from one member?**</font>

A list can hold dictionaries. Each dictionary is one record, like one row of a register.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the whole second record, then `silver`. Ask: which part picks the person, and which the field?

```python
kabir = {"id": "GM-PUN-0196", "name": "kabir menon", "plan": "silver"}
meera = {"id": "GM-CHN-0199", "name": "meera iyer", "plan": "gold"}
members = [member, kabir, meera]
print(members[1])
print(members[1]["plan"])
```

**Output**

```
{'id': 'GM-PUN-0196', 'name': 'kabir menon', 'plan': 'silver'}
silver
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** make two more records, typed in clean from two rows of the sign-ups file.
- **Line 3** puts the three records in one list.
- **Line 4** picks a record by index.
- **Line 5** picks the record first, then the field by key.

> <font color='green'>**Result**</font> Read it left to right: `members[1]["plan"]` is "the second member's plan".

### <font color='green'>Extending it: add and change a record</font>

> <font color='purple'>**Rohan joins today, and Kabir moves to Gold. What changes?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `rohan shah`, then `gold`. `append` adds a whole record; the key changes one field.

```python
members.append({"id": "GM-CHN-0267", "name": "rohan shah", "plan": "basic"})
members[1]["plan"] = "gold"
print(members[-1]["name"])
print(members[1]["plan"])
```

**Output**

```
rohan shah
gold
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** adds a fourth record to the end of the list.
- **Line 2** updates one field of the second record.
- **Lines 3 and 4** read the newest member and the changed plan.

> <font color='green'>**Result**</font> The list grows with `append()`, and each record is changed through its keys.

### <font color='purple'>Quiz 4</font>

**Question:** `books = [{"title": "atlas", "copies": 2}, {"title": "poems", "copies": 5}]`. Which line shows `5`?

**Options:**
- A) `print(books["copies"][1])`
- B) `print(books[2]["copies"])`
- C) `print(books[0]["copies"])`
- D) `print(books[1]["copies"])`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: `books` is a list, so it needs a number first; this gives a `TypeError`.
- **B)** Wrong: there are only indexes 0 and 1; this gives an `IndexError`.
- **C)** Wrong: index 0 is the first book, which shows 2.
- **D)** Correct: index 1 is the second book, and its `copies` is 5.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: turn Asha's messy form into a record we can trust. Suppose the form arrives as one line of text.

> <font color='purple'>**1. How do we cut the line into clean values?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Let learners say the five pieces before running. Expected: the id, then `asha verma bengaluru gold`.

```python
form_line = "GM-BLR-0147,  ASHA   verma ,Bangalore , Gold-Plan ,3"
fields = form_line.split(",")
parts = fields[1].lower().split()
name = parts[0] + " " + parts[1]
city = fields[2].strip().lower().replace("bangalore", "bengaluru")
plan = fields[3].strip().lower().replace("-", " ").replace("plan", "").strip()
print(fields[0])
print(name, city, plan)
```

**Output**

```
GM-BLR-0147
asha verma bengaluru gold
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** cuts the line at the commas (Topic 1).
- **Lines 3 and 4** rebuild the name from its two words; this works for a two-word name (Topics 1 and 2).
- **Lines 5 and 6** clean the city and the plan (Topic 1).

> <font color='purple'>**2. What record and fee does she get?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `5400`. `int()` is needed because `fields[4]` is text.

```python
record = {"id": fields[0], "name": name, "city": city,
          "plan": plan, "months": int(fields[4])}
if record["plan"] == "gold":
    record["fee"] = 1800 * record["months"]
elif record["plan"] == "silver":
    record["fee"] = 1200 * record["months"]
elif record["plan"] == "basic":
    record["fee"] = 800 * record["months"]
print(record["fee"])
```

**Output**

```
5400
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** build the record and convert the months (Topic 3).
- **Lines 3 to 8** choose the fee; an unknown or empty plan gets no fee, so it is never charged as Basic by accident.
- **Line 9** looks up the fee (Topic 3).

> <font color='purple'>**3. How does it join the register?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `0147`, then `asha verma`. We start a fresh register here.

```python
register = []
register.append(record)
print(register[0]["id"][-4:])
print(register[0]["name"])
```

**Output**

```
0147
asha verma
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** start an empty list and add the record (Topics 2 and 4).
- **Lines 3 and 4** read from the first record; the slice takes the last four characters of the id (Topics 2 and 4).

<p align="center"><img src="images/05_fee_before_after.png" alt="Asha's fee for 3 months: Rs 2,400 when the typed text falls to Basic, Rs 5,400 when the cleaned text matches Gold" width="900"></p>

### <font color='green'>Outcome</font>

| Asha, 3 months | Text as typed | Cleaned record |
|:--|:-:|:-:|
| Plan the program sees | `"  Gold-Plan "` | `"gold"` |
| Fee charged | Rs 2,400 | Rs 5,400 |
| Group classes | no | yes |

> <font color='green'>**Therefore,**</font> clean each value first, keep it in a dictionary under a clear key and keep the records in a list. Cleaning handles only the kinds of mess we planned for, so an unknown value should be checked by a person.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: `"GOLD " == "gold"` is `False`, because of the capitals and the space. `strip().lower()` makes it `True`.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Clean messy text | `strip`, `lower`, `replace` and `split` give new values; store the result |
| Slice text and lists | `[start:stop]` takes from start up to, not including, stop |
| Use lists | indexes start at 0; `append()` adds to the end |
| Use dictionaries | look up, add and update values by key |
| Store records | a list of dictionaries: pick the record by index, then the field by key |
| **Practical value** | You can tidy names, cities and choices typed into any form before a program acts on them |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
