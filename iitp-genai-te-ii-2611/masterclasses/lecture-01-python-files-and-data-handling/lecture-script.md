# <font color='#1d4ed8'>Lecture Script: Python Files and Data Handling</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Open the shift notes | Write a script that reads a text file into a string using a with-block | 25 |
| 2 | Read the bag list and save a new one | Parse a CSV file into rows using the csv module's reader<br>Write a list of records to a CSV file including a header row | 35 |
| 3 | Load the desk rules | Parse a JSON file from disk into Python dictionaries and lists | 20 |
| 4 | Count, date and sample the bags | Apply a standard library module such as datetime, random or collections to a stated task | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: finish the file upload early in Topic 1, then spend the most time on reading and writing CSV.
> Run the cells in order in one notebook, because later cells use names made in earlier ones.

---

## <font color='blue'>Scenario</font>

It is the morning shift on 20 December 2026 at the Pune baggage desk of an IndiGo-style airline. Two colleagues talk before the courier arrives.

> **Supervisor:** "Some bags missed their flights. Which ones must still go to their owners?"
>
> **Desk assistant:** "The bag list, the shift notes and the desk rules are in three files."
>
> **Supervisor:** "How many are overdue?"
>
> **Desk assistant:** "Yesterday my script cut each line of the bag list at the commas. I am not sure the list was right."

| File | What it holds |
|:--|:--|
| `shift_notes.txt` | a few lines left by the night shift |
| `baggage.csv` | 120 bags, one bag on each line |
| `desk_rules.json` | the desk's rules, such as how many days a delivery may take |

> <font color="red">**🎯 Instructor Note**</font> The IndiGo-style airline is only an illustrative setting; make no claim about the real airline. Bags, rules and dates are invented for teaching.
> Use Google Colab (outputs checked with Python 3.12). "Today" is fixed at 20 December 2026. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

Yesterday the assistant cut each line of the bag list at every comma and took the fourth piece as the status. One bag, `BG1002`, had the remark "Torn tag, sent on next flight". The comma inside that remark cut the line in the wrong place. The fourth piece was part of the remark, not `Delayed`.

`BG1002` was left off the courier list, and its owner waited at home for a bag that nobody was bringing.

> <font color='purple'>**How can a script read the desk's files correctly, save the list of bags still to be delivered, and tell which of them are overdue?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: a line reads `BG1002,Delhi,"Torn tag, sent on next flight",Delayed`. Cut at every comma, how many pieces: 4 or 5?
> Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We write Python in **Google Colab**. Everything we import comes with Python, so there is nothing to install.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `import`, `os`, `open`, `with`, `read` | bring in ready-made tools and read a text file |
| 2 | `csv.reader`, `csv.writer` | read and write tables kept as comma-separated text |
| 3 | `json.load` | turn a JSON file into Python values |
| 4 | `collections.Counter`, `datetime.date`, `random` | count, work with dates and pick at random |

---

## <font color='blue'>How: Walking Through the Baggage Desk</font>

```mermaid
flowchart LR
    A["Topic 1<br>Text file"] --> B["Topic 2<br>CSV in and out"]
    B --> C["Topic 3<br>JSON file"]
    C --> D["Topic 4<br>Standard library"]
    D --> E["Closing<br>The courier list"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Open the Shift Notes</font> `25 min`

> <font color='purple'>**The assistant's information sits in files. How does a Python script open a file and get its text?**</font>

In the last session you saw JSON text become Python dictionaries. Today the data starts in files, so first the files must be where Colab can see them.

A **module** is a file of ready-made Python code. The **standard library** is the set of modules that comes with Python. `import os` brings in the module `os`, which works with folders and files. After importing, you write `os.` and then the name of the tool you want.

### <font color='green'>Example: make a folder and upload the three files</font>

> <font color='purple'>**How do we put the desk's files into Colab?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: one message, and a new folder `data` in the Files panel (folder icon on the left). Press refresh there if it does not show.

```python
import os

os.makedirs("data", exist_ok=True)
print("data folder ready")
```

**Output**

```
data folder ready
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `import os` brings in the `os` module.
- **Line 3** `os.makedirs` makes the folder `data`. `exist_ok=True` means "do not complain if it is already there".
- **Line 4** Confirms that the cell finished.

Now open the Files panel and open the menu of the `data` folder (hover over the folder, or right-click it). Choose the upload option (labelled **Upload** at the time of writing; the wording in Colab may differ) and pick `shift_notes.txt`, `baggage.csv` and `desk_rules.json`. Then run the next cell to check that all three landed inside `data`.

```python
print(sorted(os.listdir("data")))
```

**Output**

```
['baggage.csv', 'desk_rules.json', 'shift_notes.txt']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `os.listdir` gives the names inside `data` as a list, and `sorted` puts them in order.

> <font color='green'>**Result**</font> All three files are in `data`. A path such as `data/shift_notes.txt` means "the file `shift_notes.txt` inside the folder `data`".

> <font color='#b45309'>**Common mistake**</font> Using the upload button at the top of the Files panel. It usually puts the files next to `data`, not inside it, so this cell prints `[]`. Upload them again through the menu of the `data` folder.

> <font color="red">**🎯 Instructor Note**</font> Share the three files before class. Colab removes uploaded files when the runtime ends, so upload again in a new session.
> Menu names in Colab can change: check them in live Colab before class.

### <font color='green'>Example: read the shift notes into a string</font>

> <font color='purple'>**What did the night shift write?**</font>

`open` connects the script to a file, and `read` gives the whole content as one string. A **with-block** closes the file for you when the indented lines finish. `encoding="utf-8"` says how the letters are stored in the file.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the four lines of the note. Ask which line is indented and why.

```python
with open("data/shift_notes.txt", encoding="utf-8") as file:
    notes = file.read()

print(notes)
```

**Output**

```
Pune arrivals desk: night shift, 19 December 2026
Send the courier list before 10 am.
Delayed bags go out first.
Heavy bags need two people to lift.

```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `open` takes the path. `as file` gives the open file a name. The colon starts the with-block.
- **Line 2** `file.read()` reads everything and stores it in `notes`.
- **Line 4** This line is not indented, so it runs after the file is closed.

> <font color='green'>**Result**</font> The whole file is now one string called `notes`.

### <font color='green'>Extending it: it is an ordinary string</font>

> <font color='purple'>**Is the file closed, and can we still work with the text?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `True`, the type `str`, then 4 and the first line. Common guess: the text is lost when the file closes.

```python
print(file.closed)
print(type(notes))
lines = notes.splitlines()
print(len(lines))
print(lines[0])
```

**Output**

```
True
<class 'str'>
4
Pune arrivals desk: night shift, 19 December 2026
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `closed` is `True` because the with-block has ended.
- **Line 2** What we read is a `str`.
- **Line 3** The string method `splitlines` cuts the text into a list of lines.
- **Lines 4 and 5** Count the lines and show the first one, using the list skills you already have.

> <font color='green'>**Result**</font> Reading gives a string that stays after the file closes. Every string method works on it.

### <font color='green'>Extending it: a wrong file name</font>

> <font color='purple'>**What happens if one letter of the name is missing?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Ask learners to find the difference in the file name.

```python
with open("data/shift_note.txt", encoding="utf-8") as file:
    print(file.read())
```

**Output** (last line of the error)

```
FileNotFoundError: [Errno 2] No such file or directory: 'data/shift_note.txt'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** There is no `shift_note.txt`, so `open` stops with `FileNotFoundError`.
- **Line 2** This line never runs.

> <font color='green'>**Result**</font> The error names the path that was tried. Compare it with the Files panel, letter by letter.

> <font color='#b45309'>**Common mistake**</font> Leaving out the folder, as in `open("shift_notes.txt")`. The file is inside `data`, so the path must say so.

### <font color='purple'>Quiz 1</font>

**Question:** After this code runs, which statement is true?

```python
with open("data/shift_notes.txt", encoding="utf-8") as file:
    text = file.read()
```

**Options:**
- A) The file stays open until you close the notebook
- B) The file is closed, and `text` is still a string you can use
- C) The file is closed, and `text` is now empty
- D) `text` is a list with one item for each line

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the with-block closes the file when its indented lines finish.
- **B)** Correct: the content was copied into `text` before the file closed.
- **C)** Wrong: closing the file does not change a string already read from it.
- **D)** Wrong: `read` gives one string. A list of lines needs `splitlines`.

---

## <font color='blue'>Topic 2: Read the Bag List and Save a New One</font> `35 min`

> <font color='purple'>**We can read any file as text. The bag list is text too, so why did cutting it at commas go wrong?**</font>

A **CSV** file (comma-separated values) stores a table as text. Each line is a row, and commas separate the columns. When a value itself contains a comma, CSV writes it inside double quotes.

### <font color='green'>Example: cut at commas, then use csv.reader</font>

> <font color='purple'>**What do the two ways make of the line for `BG1002`?**</font>

The `csv` module knows the quoting rule. `csv.reader` gives each row as a list of strings. `newline=""` leaves the line endings for the module to handle.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 7 pieces for the cut line, 6 for the reader. Common guess: 6 both times.

```python
import csv

with open("data/baggage.csv", newline="", encoding="utf-8") as file:
    text_lines = file.read().splitlines()
with open("data/baggage.csv", newline="", encoding="utf-8") as file:
    rows = list(csv.reader(file))

print(len(text_lines[2].split(",")), text_lines[2].split(","))
print(len(rows[2]), rows[2])
```

**Output**

```
7 ['BG1002', 'Delhi', '"Torn tag', ' sent on next flight"', 'Delayed', '18.5', '2026-12-16']
6 ['BG1002', 'Delhi', 'Torn tag, sent on next flight', 'Delayed', '18.5', '2026-12-16']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the `csv` module.
- **Lines 3 and 4** Read the file as plain text, as in Topic 1, and split it into lines.
- **Lines 5 and 6** Read it again with `csv.reader`. `list` collects every row, so `rows` is a list of lists.
- **Lines 8 and 9** Show the same line both ways. Index 2 is the third line, because the first line is the header.

> <font color='green'>**Result**</font> Cutting at commas broke the remark into two pieces. `csv.reader` kept it as one value and dropped the quotes.

<p align="center"><img src="images/01_pieces_per_line.png" alt="Bar chart of the 120 bag lines cut at every comma: 102 lines give 6 pieces and 18 lines give 7 pieces, while csv.reader gives 6 values for all 120" width="900"></p>

### <font color='green'>Extending it: the header and the records</font>

> <font color='purple'>**Which row holds the column names, and what type is a weight?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: six names, 120, then `18.5` as `str`. Common guess: the weight is a `float`.

```python
header = rows[0]
records = rows[1:]
print(header)
print(len(records))
print(records[1][4], type(records[1][4]))
print(float(records[1][4]) + 1)
```

**Output**

```
['bag_tag', 'from_city', 'remark', 'status', 'weight_kg', 'reported_on']
120
18.5 <class 'str'>
19.5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** The first row is the header. A slice keeps the rest as records.
- **Lines 3 and 4** Show the column names and count the bags.
- **Line 5** Index 4 is `weight_kg`. The reader gives it as text.
- **Line 6** Convert with `float` before doing arithmetic.

> <font color='green'>**Result**</font> There are 120 bags, and every value arrives as a string.

### <font color='green'>Extending it: find the delayed bags both ways</font>

> <font color='purple'>**How many delayed bags did cutting at commas miss?**</font>

The status is at index 3. A **delayed** bag has missed its flight and has not reached its owner.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: the reader finds more. The gap is the delayed bags with a comma in the remark.

```python
naive = []
for line in text_lines[1:]:
    if line.split(",")[3] == "Delayed":
        naive.append(line)
pending = []
for row in records:
    if row[3] == "Delayed":
        pending.append(row)
print(len(naive), len(pending))
```

**Output**

```
25 32
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 4** Repeat yesterday's method: cut each line and test the fourth piece.
- **Lines 5 to 8** Test index 3 of each row from the reader.
- **Line 9** Compares the two counts.

> <font color='green'>**Result**</font> The reader finds 32 delayed bags. Cutting at commas found 25, so 7 bags would have been left behind.

<p align="center"><img src="images/02_delayed_found.png" alt="Bar chart of delayed bags found: 25 by cutting lines at commas and 32 with csv.reader" width="900"></p>

### <font color='green'>Extending it: write the delayed bags to a new CSV file</font>

> <font color='purple'>**How do we hand the courier a file with column names on top?**</font>

Open the file in `"w"` (write) mode. `writerow` writes one row, and `writerows` writes a list of rows.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: no printed output; `delayed_bags.csv` appears in the Files panel after a refresh.

```python
with open("delayed_bags.csv", "w", newline="", encoding="utf-8") as file:
    writer = csv.writer(file)
    writer.writerow(header)
    writer.writerows(pending)
print("saved", len(pending), "records")
```

**Output**

```
saved 32 records
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `"w"` creates the file, or replaces it if it exists.
- **Line 2** Makes a writer for this file.
- **Line 3** Writes the header row first.
- **Line 4** Writes every delayed bag, one row each.
- **Line 5** Reports how many records were saved, after the file is closed.

> <font color='green'>**Result**</font> The new file has one header line and 32 bag lines.

### <font color='green'>Extending it: check the file you wrote</font>

> <font color='purple'>**Did the comma inside the remark survive?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 33 lines, the header, and `BG1002` with quotes around its remark.

```python
with open("delayed_bags.csv", encoding="utf-8") as file:
    saved = file.read().splitlines()

print(len(saved))
print(saved[0])
print(saved[1])
```

**Output**

```
33
bag_tag,from_city,remark,status,weight_kg,reported_on
BG1002,Delhi,"Torn tag, sent on next flight",Delayed,18.5,2026-12-16
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Read the new file as text, as in Topic 1.
- **Lines 4 to 6** Show the line count, the header and the first bag.

> <font color='green'>**Result**</font> `csv.writer` added the quotes by itself, so the next reader will get the remark as one value.

> <font color='#b45309'>**Common mistake**</font> Writing the header inside a loop over the records, which repeats it before every bag. Write it once, before the records.

### <font color='purple'>Quiz 2</font>

**Question:** How many lines does `list.csv` have after this code?

```python
with open("list.csv", "w", newline="", encoding="utf-8") as file:
    writer = csv.writer(file)
    writer.writerow(["tag", "city"])
    writer.writerows([["A1", "Delhi"], ["A2", "Pune"], ["A3", "Surat"]])
```

**Options:**
- A) 2
- B) 3
- C) 4
- D) 8

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: this counts the two writing calls, but `writerows` writes one line per record.
- **B)** Wrong: 3 counts only the records and leaves out the header.
- **C)** Correct: one header line and three record lines.
- **D)** Wrong: 8 counts the single values. One row makes one line.

---

## <font color='blue'>Topic 3: Load the Desk Rules</font> `20 min`

> <font color='purple'>**We have the delayed bags. The limits that decide what to do with them are in a JSON file. How do we load it?**</font>

Last session you saw how JSON values become Python types. `json.loads` parses JSON held in a string; `json.load` (no `s`) parses straight from an open file.

### <font color='green'>Example: load desk_rules.json</font>

> <font color='purple'>**What does Python hold after loading the file?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `dict`, the rules, then the number 2. Point out `False` and `None` in the printed dictionary.

```python
import json

with open("data/desk_rules.json", encoding="utf-8") as file:
    rules = json.load(file)

print(type(rules))
print(rules)
print(rules["target_days"])
```

**Output**

```
<class 'dict'>
{'desk': 'Pune arrivals', 'target_days': 2, 'heavy_limit_kg': 20, 'night_courier': False, 'courier_areas': ['Pune', 'Satara', 'Lonavala'], 'holiday_note': None}
2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the `json` module.
- **Lines 3 and 4** Open the file and parse its content into `rules`.
- **Lines 6 and 7** The JSON object became a dictionary. `false` became `False` and `null` became `None`.
- **Line 8** Read a value by its key.

> <font color='green'>**Result**</font> The file is now a Python dictionary. A delayed bag should reach its owner within 2 days.

### <font color='green'>Extending it: lists and missing values inside</font>

> <font color='purple'>**Does the courier go to Satara, and is there a holiday note?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `list`, `True`, `True`. Ask how `is None` differs from comparing with the text "null".

```python
areas = rules["courier_areas"]
print(type(areas))
print("Satara" in areas)
print(rules["holiday_note"] is None)
```

**Output**

```
<class 'list'>
True
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The value under `courier_areas` was a JSON array.
- **Line 2** It is now a Python list.
- **Line 3** `in` checks the list.
- **Line 4** `null` in the file is `None` in Python.

> <font color='green'>**Result**</font> Objects become dictionaries and arrays become lists, at every level.

### <font color='green'>Extending it: use a rule on the CSV rows</font>

> <font color='purple'>**Which delayed bags are so heavy that two people must lift them?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a short list of tags. A bag of exactly 20.0 kg is not above the limit.

```python
heavy = []
for row in pending:
    if float(row[4]) > rules["heavy_limit_kg"]:
        heavy.append(row[0])
print(len(heavy))
print(heavy)
```

**Output**

```
7
['BG1005', 'BG1024', 'BG1039', 'BG1049', 'BG1054', 'BG1067', 'BG1116']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Start an empty list and visit each delayed bag (Topic 2).
- **Line 3** Converts the weight and compares it with the limit from the JSON file.
- **Line 4** Keeps the bag tag.
- **Lines 5 and 6** Show the count and the tags.

> <font color='green'>**Result**</font> The limit comes from the file. If the desk changes it, we edit the file and run the cells again, with no change to the code.

<p align="center"><img src="images/03_delayed_weights.png" alt="Bar chart of the weights of the 32 delayed bags, sorted, with a line at the 20 kg limit; the bars above the line are the heavy bags" width="900"></p>

### <font color='green'>Extending it: the file must really be JSON</font>

> <font color='purple'>**What if we give `json.load` the shift notes?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error at line 1, column 1, because the notes do not start like JSON.

```python
with open("data/shift_notes.txt", encoding="utf-8") as file:
    json.load(file)
```

**Output** (last line of the error)

```
JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** The text is not JSON, so parsing stops with a `JSONDecodeError` that says where it gave up.

> <font color='green'>**Result**</font> A file is parsed by what is inside it. Use `read` for notes and `json.load` for JSON.

### <font color='purple'>Quiz 3</font>

**Question:** A file holds `{"target_days": 2, "holiday_note": null, "areas": ["Pune"]}`. It is loaded with `json.load`. What are the types of the three values?

**Options:**
- A) `int`, `NoneType`, `list`
- B) `str`, `NoneType`, `list`
- C) `int`, `str`, `list`
- D) `int`, `NoneType`, `dict`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: a plain whole number is `int`, `null` is `None`, and an array is a `list`.
- **B)** Wrong: `2` has no quotes, so it is not a string.
- **C)** Wrong: `null` has no quotes, so it is not the text `"null"`.
- **D)** Wrong: square brackets make an array, which becomes a `list`, not a `dict`.

---

## <font color='blue'>Topic 4: Count, Date and Sample the Bags</font> `25 min`

> <font color='purple'>**The rules say 2 days. How do we count bags, measure the days each one has waited, and pick some to check?**</font>

The standard library already has tools for these jobs. The form `from module import name` brings in one tool, so you can use its name directly.

### <font color='green'>Example: count the statuses with Counter</font>

> <font color='purple'>**How many bags are there in each status?**</font>

`Counter`, from the `collections` module, takes a list and gives a dictionary-like count of each value.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 32 delayed, and the three counts add to 120. A status never seen, such as `Lost`, gives 0 and no error.

```python
from collections import Counter

statuses = []
for row in records:
    statuses.append(row[3])
counts = Counter(statuses)
print(counts)
print(counts["Delayed"], counts["Lost"])
```

**Output**

```
Counter({'Delivered': 72, 'Delayed': 32, 'Collected': 16})
32 0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Brings in `Counter` from `collections`.
- **Lines 3 to 5** Collect the status of every bag in a list.
- **Line 6** `Counter` counts each different value.
- **Line 7** Prints the counts, largest first.
- **Line 8** Look up a count by its key. A missing key gives 0.

> <font color='green'>**Result**</font> Three lines of setup and one `Counter` replace a counting loop with `get`.

<p align="center"><img src="images/04_status_counts.png" alt="Bar chart of bag statuses: 72 Delivered, 32 Delayed and 16 Collected" width="900"></p>

### <font color='green'>Extending it: days waiting with datetime</font>

> <font color='purple'>**`BG1002` was reported on 16 December. How many days has it waited?**</font>

`date` from the `datetime` module understands calendar dates. `date.fromisoformat` turns text like `2026-12-16` into a date, and subtracting two dates gives the gap.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 4, then `True`. We fix today so the answer is the same every time the cell runs.

```python
from datetime import date

today = date(2026, 12, 20)
reported = date.fromisoformat(records[1][5])
waited = (today - reported).days
print(records[1][0], reported, waited)
print(waited > rules["target_days"])
```

**Output**

```
BG1002 2026-12-16 4
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Brings in `date`.
- **Line 3** Today is year, month, day.
- **Line 4** Converts the text at index 5 (`reported_on`) into a date.
- **Line 5** `.days` gives the gap as a whole number.
- **Lines 6 and 7** Show the result and compare it with the rule from Topic 3.

> <font color='green'>**Result**</font> `BG1002` has waited 4 days, which is more than 2, so it is overdue.

### <font color='green'>Extending it: all the overdue bags</font>

> <font color='purple'>**How many delayed bags are past the 2-day rule?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask for a guess out of 32. A bag that has waited exactly 2 days is not overdue.

```python
def days_waiting(row):
    return (today - date.fromisoformat(row[5])).days

overdue = []
for row in pending:
    if days_waiting(row) > rules["target_days"]:
        overdue.append(row)
print(len(overdue), "of", len(pending))
```

**Output**

```
13 of 32
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** A function that gives the days a bag has waited.
- **Lines 4 to 7** Keep the delayed bags that waited longer than the rule allows.
- **Line 8** Shows how many are overdue.

> <font color='green'>**Result**</font> 13 of the 32 delayed bags are overdue.

<p align="center"><img src="images/05_days_waiting.png" alt="Bar chart of the 32 delayed bags by days waited, with a line after 2 days; 13 bags are beyond it" width="900"></p>

### <font color='green'>Extending it: pick bags to check with random</font>

> <font color='purple'>**The supervisor wants to phone the owners of 3 delayed bags. How do we pick fairly?**</font>

`random.sample` picks different items from a list. `random.seed` fixes the starting point, so the same code gives the same picks again.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three different tags, and the same three on a second run. Remove the seed line and run twice to compare.

```python
import random

tags = []
for row in pending:
    tags.append(row[0])
random.seed(7)
print(random.sample(tags, 3))
```

**Output**

```
['BG1068', 'BG1035', 'BG1087']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the `random` module.
- **Lines 3 to 5** Collect the tags of the delayed bags.
- **Line 6** Sets the seed.
- **Line 7** Picks 3 different tags.

> <font color='green'>**Result**</font> Python makes the choice, not the assistant, and the seed lets a colleague repeat it.

> <font color='#b45309'>**Common mistake**</font> Saving your own notebook helper as `random.py` or `csv.py` next to your work. `import` may then load your file in place of the standard module.

### <font color='purple'>Quiz 4</font>

**Question:** What does this code print?

```python
from collections import Counter
seen = Counter(["Delayed", "Collected", "Delayed"])
print(seen["Delayed"], seen["Lost"])
```

**Options:**
- A) `1 0`
- B) `2 1`
- C) A `KeyError`, because `"Lost"` is not in the list
- D) `2 0`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: `"Delayed"` appears twice, and `Counter` counts every appearance.
- **B)** Wrong: `"Collected"` appears once, but the code asks for `"Lost"`.
- **C)** Wrong: a plain dictionary raises `KeyError`, but a `Counter` gives 0 for a missing key.
- **D)** Correct: two `"Delayed"` items and no `"Lost"` item.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: a comma inside a remark left `BG1002` off the courier list. We now build the list again, using each topic once.

> <font color='purple'>**1. What did the night shift ask for?**</font>

```python
with open("data/shift_notes.txt", encoding="utf-8") as file:
    print(file.read().splitlines()[1])
```

**Output**

```
Send the courier list before 10 am.
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Read the notes and show the second line (Topic 1).

> <font color='purple'>**2. Which bags are overdue, and can we save them for the courier?**</font>

```python
with open("call_list.csv", "w", newline="", encoding="utf-8") as file:
    writer = csv.writer(file)
    writer.writerow(header + ["days_waiting"])
    for row in overdue:
        writer.writerow(row + [days_waiting(row)])
with open("call_list.csv", newline="", encoding="utf-8") as file:
    final = list(csv.reader(file))
print(len(final) - 1, "bags to deliver first")
print(final[1])
```

**Output**

```
13 bags to deliver first
['BG1002', 'Delhi', 'Torn tag, sent on next flight', 'Delayed', '18.5', '2026-12-16', '4']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Open a new file in `"w"` mode and make a writer (Topic 2).
- **Line 3** Writes the header with one extra column name (Topic 2).
- **Lines 4 and 5** Write each overdue bag with its days (Topics 2 and 4). `+` joins two lists.
- **Lines 6 and 7** Read the file back with `csv.reader` (Topic 2).
- **Lines 8 and 9** Show the count, without the header, and the first bag.

The list `overdue` came from the CSV rows (Topic 2), the 2-day rule in the JSON file (Topic 3) and the date gap (Topic 4).

### <font color='green'>Outcome</font>

| | Cutting at commas | Reading with `csv.reader` |
|:--|:-:|:-:|
| Delayed bags found (out of 32) | 25 | 32 |
| `BG1002` on the list | No | Yes |
| Overdue bags sent to the courier | cannot be trusted | 13 |

> <font color='green'>**Therefore,**</font> read the CSV with the `csv` module, take the limits from the JSON file, and let `datetime` measure the wait. The courier gets 13 overdue bags first, and `BG1002` is among them.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: cutting `BG1002,Delhi,"Torn tag, sent on next flight",Delayed` gives 5 pieces, though the line holds 4 values.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Read a text file with a with-block | `with open(path) as file:` then `file.read()`; the file closes by itself |
| Parse a CSV file with `csv.reader` | each row is a list of strings, and commas inside quotes stay in one value |
| Write records to a CSV file with a header | open in `"w"` mode, `writerow(header)`, then `writerows(records)` |
| Parse a JSON file | `json.load(file)` gives dictionaries, lists, numbers, strings, `True`/`False` and `None` |
| Use a standard library module | `Counter` counts, `date` measures gaps in days, `random` picks, and a seed repeats the pick |
| **Practical value** | You can turn files that others send you into a correct, shareable list without retyping anything |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
