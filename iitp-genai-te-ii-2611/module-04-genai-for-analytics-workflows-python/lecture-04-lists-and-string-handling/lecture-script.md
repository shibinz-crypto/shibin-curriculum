# <font color='#1d4ed8'>Lecture Script: Lists and String Handling</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Keep the bookings in one list | Write a list and access its elements using positive and negative indexing | 27 |
| 2 | Cut out part of the list | Extract a sub-list using slice notation with start, stop and step | 22 |
| 3 | Add late bookings and put them in order | Apply append and extend to add items to the end of a list<br>Apply sorted to order a list, controlling direction with the reverse flag | 28 |
| 4 | Read and clean the text | Extract a substring using indexing and slicing<br>Apply string methods to normalise casing and whitespace in a text value | 28 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: spend the time on negative indexes, the stop position of a slice, `append` against `extend`, and storing a cleaned string.
> Keep `reverse=True` and string slicing quick, because string slicing follows the same rules as list slicing.

---

## <font color='blue'>Scenario</font>

The gate desk of a cinema hall gets its guest list from a BookMyShow-style ticketing app. For the 6:30 pm show, the first lines on the desk screen look like this.

```text
PUN-F12-1830 |   anita RAO
PUN-F13-1830 | Rahul Mehta
PUN-C04-1830 | SANA SHAIKH
PUN-H09-1830 | vikram  joshi
PUN-A01-1830 | Meera Nair
PUN-D07-1830 |   farhan ALI
```

Each line has a **booking code** (city, seat and show time) and the guest's **name exactly as it was typed** while booking. Late bookings keep arriving, and the manager wants the list in order.

> <font color="red">**🎯 Instructor Note**</font> BookMyShow is only the setting; do not claim it works this way. All names, codes, prices and the 120 bookings in `data/show_bookings.csv` are invented for teaching.
> Learners type the short lists into cells by hand; they do not open the file in code. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

Anita Rao reaches the gate five minutes before the show. The desk types **Anita Rao** and checks it against the list. The list holds `"  anita RAO "`, with extra spaces and mixed capitals, so the computer says it is not the same name. Anita is sent to the help counter and misses the start of the film, although she has paid for her seats.

> <font color='purple'>**How do we keep a show's bookings in one place, pick out the ones we need, add late ones, put them in order, and read and clean the text in each?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "What does `"  anita RAO " == "Anita Rao"` give: True, False or an error?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep writing Python in **Google Colab**, in a new notebook. The same notebook carries from one topic to the next, so run the cells in order.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `[ ]`, index, `len`, `for` | keep many values under one name and reach any one of them |
| 2 | `[start:stop:step]` | take a part of a list as a new list |
| 3 | `append`, `extend`, `sorted`, `reverse=True` | add to the end of a list and order it |
| 4 | string index and slice, `strip`, `lower`, `upper`, `title`, `split`, `join` | pull out part of a text and tidy it |

---

## <font color='blue'>How: Walking Through the Show Gate List</font>

```mermaid
flowchart LR
    A["Topic 1<br>Lists and indexes"] --> B["Topic 2<br>List slices"]
    B --> C["Topic 3<br>append, extend, sorted"]
    C --> D["Topic 4<br>Slice and clean text"]
    D --> E["Closing<br>A gate list that works"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Keep the Bookings in One List</font> `27 min`

> <font color='purple'>**The desk has many names to handle. Do we need a separate variable for each guest?**</font>

Last session you wrote functions that take values and return a result. Before that, you used `for` loops over a `range` and over the letters of a string. So far, each variable has held one value. Today one name holds many values.

A **list** is a row of values kept in order under one name. You write it with square brackets, with commas between the values. Each value in a list is called an **element**.

### <font color='green'>Example: the first six guests as a list</font>

> <font color='purple'>**How do we store the six names on the screen, and ask how many there are?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the six names in square brackets, in the same order, then 6. The extra spaces and capitals stay as typed.

```python
names = ["  anita RAO ", "Rahul Mehta", "SANA SHAIKH",
         "vikram  joshi", "Meera Nair ", "  farhan ALI"]
print(names)
print(len(names))
```

**Output**

```
['  anita RAO ', 'Rahul Mehta', 'SANA SHAIKH', 'vikram  joshi', 'Meera Nair ', '  farhan ALI']
6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Create the list and name it `names`. A list inside brackets can continue onto the next line.
- **Line 3** Prints the whole list. Python shows each text value inside quotes.
- **Line 4** `len` (short for length) gives the number of elements.

> <font color='green'>**Result**</font> One name, `names`, now holds six guests, in the order in which we wrote them.

### <font color='green'>Extending it: positive indexing</font>

> <font color='purple'>**How do we get only the first guest, the second or the sixth?**</font>

Each element has a position number called its **index**. Counting starts at **0**, not 1. You write the index in square brackets after the list name.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: the Anita entry, `Rahul Mehta`, then the farhan entry. Common guess: `names[1]` is the first guest.

```python
print(names[0])
print(names[1])
print(names[5])
```

**Output**

```
  anita RAO 
Rahul Mehta
  farhan ALI
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Index 0 is the first element. The spaces at its start are part of the value.
- **Line 2** Index 1 is the second element.
- **Line 3** Six elements have indexes 0 to 5, so index 5 is the last one.

> <font color='green'>**Result**</font> The first element is at index 0, and the last is at index `len(names) - 1`.

### <font color='green'>Extending it: negative indexing</font>

> <font color='purple'>**How do we get the last guest without counting how long the list is?**</font>

A **negative index** counts from the end. `-1` is the last element, `-2` the one before it.

<p align="center"><img src="images/01_list_indexes.png" alt="Table of the six names with their positive indexes 0 to 5 on the left and negative indexes -6 to -1 on the right" width="900"></p>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the farhan entry, `Meera Nair`, then the Anita entry. Common guess: `-0` is the last element, but `-0` is the same as `0`.

```python
print(names[-1])
print(names[-2])
print(names[-6])
```

**Output**

```
  farhan ALI
Meera Nair 
  anita RAO 
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The last element, the same one as `names[5]`.
- **Line 2** The second from the end.
- **Line 3** Six from the end is the first element, the same one as `names[0]`.

> <font color='green'>**Result**</font> Every element can be reached from either side. `names[-1]` is the last element whatever the length of the list.

### <font color='green'>Extending it: an index that does not exist</font>

> <font color='purple'>**The list has six names. What does index 6 give?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error, because the last index is 5. Common guess: it gives the last name.

```python
print(names[6])
```

**Output** (last line of the error)

```
IndexError: list index out of range
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** There is no element at index 6, so Python stops with an `IndexError`.

> <font color='#b45309'>**Common mistake**</font> Using `names[len(names)]` for the last element. It is one past the end. Use `names[-1]`.

### <font color='green'>Extending it: looping over the list</font>

> <font color='purple'>**How do we go through every booking, one at a time?**</font>

A `for` loop takes one element of a list on each pass, just as it took one letter of a string. The amounts below are what the same six guests paid, at Rs 250 a seat.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: one line, `Total: 4250`. The `print` is not indented, so it runs once.

```python
amounts = [500, 250, 1000, 750, 500, 1250]
total = 0
for amount in amounts:
    total = total + amount
print("Total:", total)
```

**Output**

```
Total: 4250
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A list can hold numbers too. The order matches `names`: the first amount belongs to the first guest.
- **Line 2** Starts the total at 0.
- **Lines 3 and 4** `amount` takes each element in turn and is added to `total`.
- **Line 5** Runs after the loop and shows the sum.

> <font color='green'>**Result**</font> The six bookings add up to Rs 4250.

When you also need the position, loop over the indexes with `range(len(names))`.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: six lines, numbered 0 to 5, each with its name. `range(6)` stops before 6, so there is no `IndexError`.

```python
for i in range(len(names)):
    print(i, names[i])
```

**Output**

```
0   anita RAO 
1 Rahul Mehta
2 SANA SHAIKH
3 vikram  joshi
4 Meera Nair 
5   farhan ALI
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `len(names)` is 6, so `i` takes the values 0 to 5.
- **Line 2** Prints the index and the element stored there.

> <font color='green'>**Result**</font> Loop over the list when you need the values. Loop over `range(len(...))` when you need the positions as well.

### <font color='purple'>Quiz 1</font>

**Question:** `seats = ["A1", "A2", "A3", "A4", "A5"]`. What does `print(seats[-2])` show?

**Options:**
- A) `A2`
- B) `A3`
- C) `A4`
- D) An `IndexError`, because an index cannot be negative

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `A2` is at index 1, counted from the start.
- **B)** Wrong: `A3` is at index -3, the third from the end.
- **C)** Correct: -1 is `A5`, so -2 is `A4`.
- **D)** Wrong: negative indexes are allowed and count from the end.

---

## <font color='blue'>Topic 2: Cut Out Part of the List</font> `22 min`

> <font color='purple'>**One index gives one guest. The desk wants to call the guests in small groups. How do we take several at once?**</font>

A **slice** is a part of a list, returned as a new list. You write `names[start:stop]`. The slice begins at index `start` and stops **before** index `stop`, the same way `range` does.

### <font color='green'>Example: a slice with start and stop</font>

> <font color='purple'>**Who are the guests from index 1 up to, but not including, index 4?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: three names, from Rahul to vikram. Common guess: four names, including Meera.

```python
group = names[1:4]
print(group)
print(len(group))
```

**Output**

```
['Rahul Mehta', 'SANA SHAIKH', 'vikram  joshi']
3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Takes the elements at indexes 1, 2 and 3 and stores them as a new list, `group`.
- **Line 2** Shows the new list.
- **Line 3** The count is `stop - start`, here 4 - 1 = 3, when both positions are inside the list.

> <font color='green'>**Result**</font> A slice includes the start position and leaves out the stop position.

### <font color='green'>Extending it: leaving out start or stop</font>

> <font color='purple'>**How do we split the list into the first three and the rest?**</font>

If you leave out `start`, the slice begins at the first element. If you leave out `stop`, it runs to the end.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: two lists of three names each, with no name repeated and none missed. Then the last two names.

```python
print(names[:3])
print(names[3:])
print(names[-2:])
```

**Output**

```
['  anita RAO ', 'Rahul Mehta', 'SANA SHAIKH']
['vikram  joshi', 'Meera Nair ', '  farhan ALI']
['Meera Nair ', '  farhan ALI']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Indexes 0, 1 and 2.
- **Line 2** Index 3 to the end.
- **Line 3** Starts two from the end and runs to the end, so it gives the last two.

> <font color='green'>**Result**</font> `names[:3]` and `names[3:]` together make the whole list, because index 3 is left out of the first and included in the second.

### <font color='green'>Extending it: the step</font>

> <font color='purple'>**The hall has two doors. How do we send every other guest to each door?**</font>

A third number, the **step**, says how far to move each time: `names[start:stop:step]`. A negative step moves from the end towards the start.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: indexes 0, 2, 4, then 1, 3, 5, then the whole list backwards.

```python
print(names[::2])
print(names[1::2])
print(names[::-1])
```

**Output**

```
['  anita RAO ', 'SANA SHAIKH', 'Meera Nair ']
['Rahul Mehta', 'vikram  joshi', '  farhan ALI']
['  farhan ALI', 'Meera Nair ', 'vikram  joshi', 'SANA SHAIKH', 'Rahul Mehta', '  anita RAO ']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Starts at the beginning and takes every second element.
- **Line 2** Starts at index 1 and takes every second element.
- **Line 3** A step of -1 walks from the last element to the first.

> <font color='green'>**Result**</font> The step chooses which elements to take and in which direction.

<p align="center"><img src="images/02_slices.png" alt="The six list positions drawn four times, with the positions picked by names[1:4], names[-2:], names[::2] and names[1::2] shaded" width="900"></p>

### <font color='green'>Extending it: a slice that goes past the end</font>

> <font color='purple'>**Index 6 gave an error. What happens if a slice asks for positions up to 20?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: two names, then an empty list, then 6. Common guess: an `IndexError`.

```python
print(names[4:20])
print(names[10:])
print(len(names))
```

**Output**

```
['Meera Nair ', '  farhan ALI']
[]
6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The slice gives what exists from index 4 and stops at the end of the list.
- **Line 2** Nothing exists from index 10, so the result is an empty list, `[]`.
- **Line 3** The list still has six elements. Slicing does not change the original.

> <font color='green'>**Result**</font> A slice never raises an `IndexError` for going past the end, and it leaves the original list as it was.

> <font color='#b45309'>**Common mistake**</font> Writing `names[0:2]` to get three guests. It gives two. For the first three, write `names[:3]`.

### <font color='purple'>Quiz 2</font>

**Question:** `row = ["F1", "F2", "F3", "F4", "F5", "F6"]`. What does `row[1:6:2]` give?

**Options:**
- A) `['F2', 'F4', 'F6']`
- B) `['F1', 'F3', 'F5']`
- C) `['F2', 'F3', 'F4', 'F5', 'F6']`
- D) `['F2', 'F4']`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: the slice takes indexes 1, 3 and 5.
- **B)** Wrong: these are indexes 0, 2 and 4, but the slice starts at index 1.
- **C)** Wrong: this ignores the step of 2.
- **D)** Wrong: stop 6 leaves out index 6 only, so index 5 (`F6`) is included.

---

## <font color='blue'>Topic 3: Add Late Bookings and Put Them in Order</font> `28 min`

> <font color='purple'>**We can read any part of the list. Now three more people book at the last minute. How do we add them?**</font>

A list can change after you create it. Two tools add to its **end**. You write them after the list name with a dot, as you did with `trip.fare()` last session.

- `append` adds **one item**.
- `extend` adds **each item from another list**.

### <font color='green'>Example: one late booking with append</font>

> <font color='purple'>**Neha Gupta books one seat. How do we add her name and her Rs 250?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 7, then `Neha Gupta 250`. Run this cell once only; each extra run adds her again.

```python
names.append("Neha Gupta")
amounts.append(250)
print(len(names))
print(names[-1], amounts[-1])
```

**Output**

```
7
Neha Gupta 250
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Adds one name to the end of `names`. The list itself changes, so there is no `=`.
- **Line 2** Adds the matching amount, so the two lists stay in step.
- **Lines 3 and 4** The list is now one longer, and the new items are at index -1.

> <font color='green'>**Result**</font> `append` added one element at the end, taking the list from 6 to 7.

### <font color='green'>Extending it: two bookings together with extend</font>

> <font color='purple'>**Two more bookings arrive as a small list. How do we add both at once?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 9, then the last three names. Run this cell once only.

```python
late = ["arjun DAS", "Priya Sen "]
names.extend(late)
amounts.extend([750, 500])
print(len(names))
print(names[-3:])
```

**Output**

```
9
['Neha Gupta', 'arjun DAS', 'Priya Sen ']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The two new names, in their own list.
- **Line 2** `extend` takes each name out of `late` and adds it to the end of `names`.
- **Line 3** Adds the two matching amounts.
- **Lines 4 and 5** The list has grown by two, and a slice shows the three newest names.

> <font color='green'>**Result**</font> `extend` added two elements, taking the list from 7 to 9.

### <font color='green'>Extending it: append and extend with the same list</font>

> <font color='purple'>**What if we give `append` a list of two seats?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: a list inside a list with length 2, then a flat list with length 3. Common guess: both have length 3.

```python
by_append = ["A1"]
by_extend = ["A1"]
by_append.append(["B1", "B2"])
by_extend.extend(["B1", "B2"])
print(by_append, len(by_append))
print(by_extend, len(by_extend))
```

**Output**

```
['A1', ['B1', 'B2']] 2
['A1', 'B1', 'B2'] 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Two lists that start the same.
- **Line 3** `append` adds its argument as **one** element, here a whole list.
- **Line 4** `extend` adds the two items separately.
- **Lines 5 and 6** Show the difference in shape and in length.

<p align="center"><img src="images/03_append_extend.png" alt="Diagram: append puts the list B1, B2 into one box, giving 2 elements. extend puts B1 and B2 into separate boxes, giving 3 elements" width="900"></p>

> <font color='green'>**Result**</font> Use `append` for one item and `extend` for several items.

> <font color='#b45309'>**Common mistake**</font> Writing `by_extend.extend("C1")` to add one seat. A string is a sequence of letters, so this adds `'C'` and `'1'` as two elements. Use `append("C1")`.

### <font color='green'>Extending it: sorted, from smallest to largest</font>

> <font color='purple'>**The manager wants to see the amounts in order. Does ordering them disturb the original list?**</font>

`sorted` takes a list and returns a **new** list in order. Numbers go from smallest to largest.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an ordered list, with repeated values side by side, then the list in booking order.

```python
ordered = sorted(amounts)
print(ordered)
print(amounts)
```

**Output**

```
[250, 250, 500, 500, 500, 750, 750, 1000, 1250]
[500, 250, 1000, 750, 500, 1250, 250, 750, 500]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a new, ordered list and stores it as `ordered`.
- **Line 2** Shows the ordered list. Equal amounts are all kept.
- **Line 3** `amounts` is unchanged, so it still matches `names` position by position.

> <font color='green'>**Result**</font> `sorted` gives an ordered copy and leaves the original alone.

### <font color='green'>Extending it: the reverse flag</font>

> <font color='purple'>**What are the three biggest amounts?**</font>

`reverse=True` is a keyword argument, like the ones you used last session. It flips the order to largest first. Without it, `reverse` is `False` by default.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: largest first, then `[1250, 1000, 750]`.

```python
high_first = sorted(amounts, reverse=True)
print(high_first)
print(high_first[:3])
```

**Output**

```
[1250, 1000, 750, 750, 500, 500, 500, 250, 250]
[1250, 1000, 750]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Orders the amounts from largest to smallest.
- **Line 2** Shows all nine.
- **Line 3** A slice from Topic 2 takes the first three.

<p align="center"><img src="images/04_sorted_amounts.png" alt="Two bar charts of the nine amounts: in booking order on the left and sorted with reverse=True, largest first, on the right" width="900"></p>

> <font color='green'>**Result**</font> Sort first, then slice, to get the top values.

### <font color='green'>Extending it: sorted and sort are not the same</font>

> <font color='purple'>**Lists also have their own `.sort()`. What does it give back?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `None`, then the copy in order. Common guess: `result` holds the ordered list.

```python
copy = amounts[:]
result = copy.sort()
print(result)
print(copy[:4])
```

**Output**

```
None
[250, 250, 500, 500]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A slice with no start and no stop makes a full copy of the list.
- **Line 2** `.sort()` reorders `copy` itself and returns nothing, so `result` holds `None`.
- **Lines 3 and 4** Show the `None` and the first four values of the reordered copy.

> <font color='green'>**Result**</font> `sorted(x)` returns a new list. `x.sort()` changes `x` and returns `None`.

### <font color='green'>Extending it: sorting the names as they are</font>

> <font color='purple'>**Can the desk get an A to Z door list from the names as typed?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: not a true A to Z. Names that start with a space come first, then capitals, then small letters.

```python
for name in sorted(names):
    print(name)
```

**Output**

```
  anita RAO 
  farhan ALI
Meera Nair 
Neha Gupta
Priya Sen 
Rahul Mehta
SANA SHAIKH
arjun DAS
vikram  joshi
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `sorted` compares text character by character. A space comes before any letter, and every capital `A` to `Z` comes before every small `a` to `z`.
- **Line 2** Prints one name per line. `arjun` lands after `SANA` because it starts with a small letter.

> <font color='green'>**Result**</font> Spaces and capitals spoil the order. The text needs cleaning before it can be sorted or matched.

### <font color='purple'>Quiz 3</font>

**Question:** What does this code print?

```python
prices = [300, 200]
prices.extend([250])
top = sorted(prices, reverse=True)
print(prices, top)
```

**Options:**
- A) `[300, 250, 200] [300, 250, 200]`
- B) `[300, 200, [250]] [300, 250, 200]`
- C) `[300, 200, 250] [200, 250, 300]`
- D) `[300, 200, 250] [300, 250, 200]`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: `sorted` returns a new list, so `prices` keeps its own order.
- **B)** Wrong: `extend` adds the item 250, not a list. `append([250])` would add a list.
- **C)** Wrong: `reverse=True` puts the largest first.
- **D)** Correct: `prices` gains 250 at the end, and `top` is the largest-first copy.

---

## <font color='blue'>Topic 4: Read and Clean the Text</font> `28 min`

> <font color='purple'>**Each booking has a code and a typed name. How do we read one part of the code, and how do we tidy the name?**</font>

A string is a sequence of characters, so it has indexes too. The index and slice rules you just used on lists also work on strings. A part of a string is called a **substring**.

### <font color='green'>Example: single characters of a booking code</font>

> <font color='purple'>**Which characters sit at the start, at index 4 and at the end of `PUN-F12-1830`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `P F 0`, then 12. The hyphens count as characters.

```python
code = "PUN-F12-1830"
print(code[0], code[4], code[-1])
print(len(code))
```

**Output**

```
P F 0
12
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores the booking code as a string.
- **Line 2** Index 0 is the first character, index 4 is the row letter, and -1 is the last character.
- **Line 3** `len` counts the characters of a string.

> <font color='green'>**Result**</font> Every character, including a hyphen or a space, has its own index.

### <font color='green'>Extending it: slicing the code into its parts</font>

> <font color='purple'>**How do we pull out the city, the seat and the show time?**</font>

<p align="center"><img src="images/05_string_slices.png" alt="The 12 characters of PUN-F12-1830 with positive and negative indexes, showing that [:3] gives PUN, [4:7] gives F12 and [-4:] gives 1830" width="900"></p>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `PUN`, `F12`, `1830`.

```python
print(code[:3])
print(code[4:7])
print(code[-4:])
```

**Output**

```
PUN
F12
1830
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The first three characters: the city.
- **Line 2** Indexes 4, 5 and 6: the seat.
- **Line 3** The last four characters: the show time, on a 24-hour clock.

> <font color='green'>**Result**</font> Because every code here has the same layout, the same slices work on every booking.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three lines, one city and time for each code.

```python
codes = ["PUN-F12-1830", "MUM-B07-2145", "DEL-H03-1530"]
for item in codes:
    print(item[:3], item[-4:])
```

**Output**

```
PUN 1830
MUM 2145
DEL 1530
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A list of three booking codes.
- **Lines 2 and 3** The loop takes one code at a time and slices its city and show time.

> <font color='green'>**Result**</font> A loop and two slices read the city and time from any number of codes.

### <font color='green'>Extending it: methods that fix spaces and capitals</font>

> <font color='purple'>**How do we turn `"  anita RAO "` into a tidy name?**</font>

A **string method** is a tool written after a string with a dot. Each one returns a **new** string.

| Method | What it returns |
|:--|:--|
| `strip()` | the text without spaces at the start and the end |
| `lower()` | all letters small |
| `upper()` | all letters capital |
| `title()` | the first letter of each word capital, the rest small |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `anita RAO`, `anita rao`, `ANITA RAO`, `Anita Rao`. Methods can be chained and run from left to right.

```python
raw = names[0]
print(raw.strip())
print(raw.strip().lower())
print(raw.strip().upper())
print(raw.strip().title())
```

**Output**

```
anita RAO
anita rao
ANITA RAO
Anita Rao
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Takes the first name from the list, using an index from Topic 1.
- **Line 2** `strip` removes the outer spaces and leaves the capitals alone.
- **Lines 3 to 5** `strip` runs first, and then the casing method works on its result.

> <font color='green'>**Result**</font> `strip().title()` turns the gate's problem entry into `Anita Rao`.

### <font color='green'>Extending it: keep the result</font>

> <font color='purple'>**If we call a method and do not store the result, does the name change?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the first line still has the spaces, the second is tidy. The square brackets make the spaces visible.

```python
name = names[0]
name.strip().title()
print("[" + name + "]")
name = name.strip().title()
print("[" + name + "]")
```

**Output**

```
[  anita RAO ]
[Anita Rao]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Takes the first name from the list again, as it was typed.
- **Line 2** Builds a tidy string and then throws it away, because nothing stores it.
- **Line 3** `name` is unchanged.
- **Line 4** Stores the tidy string back under `name`.
- **Line 5** Now the change shows.

> <font color='green'>**Result**</font> A string cannot be changed in place. Store what the method returns.

### <font color='green'>Extending it: extra spaces in the middle</font>

> <font color='purple'>**`vikram  joshi` has two spaces between the words. Does `strip` remove one?**</font>

`split()` cuts a text at its spaces and returns a list of words. `" ".join(words)` glues the words back with exactly one space between them.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the double space stays after `strip`. `split` gives two words, and `join` puts one space back.

```python
messy = names[3]
print(messy.strip().title())
words = messy.split()
print(words)
print(" ".join(words).title())
```

**Output**

```
Vikram  Joshi
['vikram', 'joshi']
Vikram Joshi
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Takes the name at index 3, `vikram  joshi`.
- **Line 2** `strip` only works at the two ends, so the inner double space stays.
- **Line 3** `split` with empty brackets treats any run of spaces as one cut, and ignores the outer spaces.
- **Line 4** The words are now a list.
- **Line 5** `join` builds one string with a single space between the words, and `title` fixes the capitals.

> <font color='green'>**Result**</font> `" ".join(text.split())` fixes outer spaces and repeated inner spaces together.

### <font color='green'>Extending it: clean the whole list</font>

> <font color='purple'>**How do we clean all nine names with one rule?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: nine tidy names in the same order as before.

```python
def clean_name(text):
    return " ".join(text.split()).title()

clean = []
for name in names:
    clean.append(clean_name(name))
print(clean[:5])
print(clean[5:])
```

**Output**

```
['Anita Rao', 'Rahul Mehta', 'Sana Shaikh', 'Vikram Joshi', 'Meera Nair']
['Farhan Ali', 'Neha Gupta', 'Arjun Das', 'Priya Sen']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** A function holds the cleaning rule in one place.
- **Line 4** Starts an empty list.
- **Lines 5 and 6** Loop over the raw names and `append` each cleaned one (Topic 3).
- **Lines 7 and 8** Two slices show the new list in two lines.

> <font color='green'>**Result**</font> `clean` holds tidy names, and `names` still holds what was typed.

> <font color='#b45309'>**Common mistake**</font> Trusting `title()` with every name. It turns `McDonald` into `Mcdonald`. To only compare two names, apply `lower()` to both sides.

### <font color='purple'>Quiz 4</font>

**Question:** `text = "  mEERA nair "`. What string does `text.strip().title()` return?

**Options:**
- A) `"  Meera Nair "`
- B) `"Meera Nair"`
- C) `"MEERA NAIR"`
- D) `"Meera nair"`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `strip` removes the spaces at both ends.
- **B)** Correct: the outer spaces go, and each word gets one capital followed by small letters.
- **C)** Wrong: all capitals is what `upper` gives.
- **D)** Wrong: `title` gives every word a capital, not only the first.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the gate: Anita Rao had paid, but the desk could not match her name. We now answer the question, using each topic once.

> <font color='purple'>**1. How do we keep the bookings and reach the first and last guest?**</font>

One list holds them all (Topic 1).

```python
print(len(clean))
print(clean[0], "|", clean[-1])
```

**Output**

```
9
Anita Rao | Priya Sen
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Counts the bookings in the cleaned list.
- **Line 2** Index 0 is the first guest and index -1 the last (Topic 1).

> <font color='purple'>**2. How do we build a door list in order and take the first group?**</font>

```python
door = sorted(clean)
print(door[:3])
print(door[-3:])
```

**Output**

```
['Anita Rao', 'Arjun Das', 'Farhan Ali']
['Rahul Mehta', 'Sana Shaikh', 'Vikram Joshi']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The late bookings are already in the list, added with `append` and `extend`, and `sorted` now gives a true A to Z (Topic 3).
- **Lines 2 and 3** Slices take the first three and the last three (Topic 2).

> <font color='purple'>**3. Will the gate find Anita now?**</font>

```python
typed = "Anita Rao"
print(names[0] == typed)
for guest in clean:
    if guest == typed:
        print("Found:", guest)
```

**Output**

```
False
Found: Anita Rao
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The name as the desk types it.
- **Line 2** The name as typed at booking does not equal the desk's spelling.
- **Lines 3 to 5** A loop compares each cleaned name (Topic 4) and reports the match.

> <font color='purple'>**4. What does her booking code tell the usher?**</font>

```python
ticket = "PUN-F12-1830"
print("City:", ticket[:3])
print("Seat:", ticket[4:7])
print("Show:", ticket[-4:])
```

**Output**

```
City: PUN
Seat: F12
Show: 1830
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Anita's booking code.
- **Lines 2 to 4** Three string slices give the city, the seat and the show time (Topic 4).

<p align="center"><img src="images/06_name_matches.png" alt="Bars out of 120 bookings: 37 names match the tidy spelling as typed, 111 after strip and title, and 120 after split, join and title" width="900"></p>

### <font color='green'>Outcome</font>

The same cleaning rule applied to all 120 bookings in the file gives this. Here the tidy spelling of a name has one space between words and a capital only at the start of each word.

| Comparing each stored name with its tidy spelling | Matches out of 120 |
|:--|:-:|
| As typed | 37 |
| After `strip()` and `title()` | 111 |
| After `split()`, `join` and `title()` | 120 |

> <font color='green'>**Therefore,**</font> the desk should keep the bookings in a list, add late ones with `append` or `extend`, and clean every name before sorting or matching it. It should use slices to pick groups of guests and to read the booking code. Matching then works for all 120 names in this file instead of 37.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: `"  anita RAO " == "Anita Rao"` gives `False`, with no error. Compare it with learners' votes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Lists and indexing | `[a, b, c]` keeps values in order; index 0 is the first and -1 is the last |
| List slicing | `[start:stop:step]` returns a new list; the stop position is left out |
| `append` and `extend` | `append` adds one item; `extend` adds each item of a sequence; both change the list |
| `sorted` and `reverse` | `sorted` returns a new ordered list; `reverse=True` puts the largest first |
| Substrings | String indexes and slices follow the list rules, so `code[-4:]` reads the last four characters |
| String methods | `strip`, `lower`, `upper` and `title` return new strings; `split` and `join` fix repeated spaces |
| **Practical value** | You can tidy a typed list of names or codes, so that searching and sorting give the answers you expect |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
