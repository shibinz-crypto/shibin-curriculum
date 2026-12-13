# <font color='#1d4ed8'>Lecture Script: Python Variables, Types & Conditionals</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Store the facts about a home | Run code in Colab cells and store values in clearly named variables<br>Identify a value as int, float, str or bool using type() | 30 |
| 2 | Work out the units and the charges | Convert between int, float and str and calculate correctly with arithmetic operators | 28 |
| 3 | Ask yes or no questions | Construct conditions with comparison operators and and / or / not | 22 |
| 4 | Let the program choose | Make a program choose a path with if / elif / else for a business rule and predict which branch runs | 28 |
| — | Closing: Outcome & Summary | | 12 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: these are first-time programmers, so let everyone run every cell. Keep the naming rules in Topic 1 quick.
> Spend the most care on converting text to numbers (Topic 2) and on the order of branches (Topic 4).

---

## <font color='blue'>Scenario</font>

Picture a Tata Power-style electricity company that sends every home a bill once a month. The homes and the rate card below are invented for teaching. Two numbers from the meter start it all.

```text
HOME C001                        MONTHLY RATE CARD
Last month's reading : 4560      First 100 units      : Rs 4.50 each
This month's reading : 4810      Next 100 units       : Rs 6.00 each
Last bill paid on time : yes     Every unit above 200 : Rs 8.50 each
Old dues pending : no            Fixed charge         : Rs 60
                                 Rs 25 off: paid on time and no old dues
```

A **unit** is what the meter counts. The units used in a month are this month's reading minus last month's reading.

> <font color="red">**🎯 Instructor Note**</font> The company is only the setting: the rate card, rules and homes are invented for teaching, not its real tariff, and we make no claim about it.
> The 120 homes are in `data/home_meter_readings.csv`; learners type the values they need. Outputs were checked with Python 3.12.

---

## <font color='blue'>Problem Statement</font>

A new billing clerk works out home C001's bill by hand. He sees that the home crossed 200 units and charges **every** unit at the highest rate.

The family pays more than they should, stands in a queue to complain, and stops trusting the next bill. The company has thousands of homes, and hand calculation will repeat such slips.

> <font color='purple'>**How do we write a program that turns two meter readings into the correct bill?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "For 250 units, is the energy charge Rs 1,475, Rs 1,500 or Rs 2,125?" Give learners 30 seconds to respond in chat.
> Do not reveal the answer yet; it is revealed in the Closing.

---

## <font color='blue'>What We Will Use</font>

We write Python in **Google Colab**, a free notebook that runs in the browser. You need only a Google account.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | cells, `print()`, `=`, `type()` | run code, store values, check what kind they are |
| 2 | `int()`, `float()`, `str()`, `+ - * / // %` | convert values and calculate |
| 3 | `== != > < >= <=`, `and`, `or`, `not` | ask questions that answer `True` or `False` |
| 4 | `if`, `elif`, `else` | run only the lines that fit the case |

---

## <font color='blue'>How: Walking Through the Electricity Bill</font>

```mermaid
flowchart LR
    A["Topic 1<br>Store the facts"] --> B["Topic 2<br>Calculate"]
    B --> C["Topic 3<br>Ask questions"]
    C --> D["Topic 4<br>Choose a path"]
    D --> E["Closing<br>The correct bill"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Store the Facts About a Home</font> `30 min`

> <font color='purple'>**Before the computer can work out a bill, where do the home's details go?**</font>

### <font color='green'>Example: your first cells in Colab</font>

> <font color='purple'>**How do we make the computer show a line of text?**</font>

Open `colab.research.google.com` and create a new notebook (**File**, then **New notebook in Drive**). A notebook is made of **cells**. Type the line below in a code cell, then press the play button beside it or **Shift + Enter**.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the words appear under the cell, without the quotes. The first run may take longer while Colab connects.
> Colab's menu names and shortcuts can change; if a label differs, show learners the current one on your screen.

```python
print("Electricity bill helper")
```

**Output**

```
Electricity bill helper
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `print()` shows whatever is inside the brackets. The quotes mark the start and end of a piece of text, and they are not printed.

> <font color='green'>**Result**</font> The computer ran our instruction and showed the answer under the cell.

| Action in Colab | How |
|:--|:--|
| Run the cell and move to the next one | **Shift + Enter** |
| Run the cell and stay on it | **Ctrl + Enter** (**Cmd + Enter** on a Mac) |
| Add a new code cell | **+ Code** |

### <font color='green'>Extending it: put the home's details in variables</font>

> <font color='purple'>**How do we keep home C001's details so that later cells can use them?**</font>

A **variable** is a name that holds a value. The sign `=` means "store the value on the right under the name on the left".

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: one line with the id and both readings, separated by spaces. The first five lines show nothing.

```python
customer_id = "C001"
previous_reading = 4560
current_reading = 4810
paid_on_time = True
has_old_dues = False
print(customer_id, previous_reading, current_reading)
```

**Output**

```
C001 4560 4810
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** stores the text `C001`. Text goes inside quotes.
- **Lines 2 and 3** store the two readings. Numbers have no quotes and no commas.
- **Lines 4 and 5** store yes and no answers as `True` and `False`, with a capital first letter.
- **Line 6** prints three stored values. There are no quotes, so Python looks up what each name holds.

> <font color='green'>**Result**</font> The home's details now have names, and every later cell in this notebook can use them.

### <font color='green'>Extending it: a variable can change</font>

> <font color='purple'>**If we copy a value and then change the first name, does the copy change too?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Take guesses in chat. Give learners 30 seconds to respond in chat. Expected: `300 250`. Common wrong guess: `300 300`.

```python
units_used = 250
billed_units = units_used
units_used = 300
print(units_used, billed_units)
```

**Output**

```
300 250
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** stores 250 under `units_used`.
- **Line 2** stores the value that `units_used` holds right now, 250, under `billed_units`.
- **Line 3** replaces the value of `units_used`. `billed_units` is not touched.
- **Line 4** shows both values.

> <font color='green'>**Result**</font> A variable holds its latest value. Lines run from top to bottom, so the order matters.

### <font color='green'>Extending it: names must match exactly</font>

> <font color='purple'>**Is `Units_used` the same name as `units_used`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Colab shows a longer message, and its layout and the "Did you mean" hint may differ; read the line that starts with `NameError` together.

```python
print(Units_used)
```

**Output**

```
NameError: name 'Units_used' is not defined. Did you mean: 'units_used'?
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** asks for a name with a capital U. Python treats capital and small letters as different, so it finds no such name.
- The output shows the last line of the error message, which names the problem. Python may also suggest the closest name it knows.

> <font color='green'>**Result**</font> A `NameError` means the name is unknown: check the spelling, and check that the cell that creates it has been run.

Rules and habits for names:

| Name | Allowed? | Why |
|:--|:-:|:--|
| `current_reading` | yes | small letters and underscores, and it says what it holds |
| `reading2` | yes | a digit may come after the first character |
| `2nd_reading` | no | a name cannot start with a digit |
| `current reading` | no | a name cannot contain a space |
| `True` | no | Python already uses this word |
| `x` | yes, but poor | nobody can tell what it holds |

> <font color='#b45309'>**Common mistake**</font> Colab remembers names only while the session is running. After **Runtime**, then **Restart session**, run the earlier cells again from the top.

### <font color='green'>Extending it: what kind of value is it?</font>

> <font color='purple'>**What kind of value does each of our names hold?**</font>

Every value has a **type**. We use four today.

| Type | Holds | Example |
|:--|:--|:--|
| `int` | a whole number | `4560` |
| `float` | a number with a decimal point | `8.5` |
| `str` | text, inside quotes | `"C001"` |
| `bool` | a truth value | `True` or `False` |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask learners to name the four types before running. Expected order: `int`, `float`, `str`, `bool`.

```python
top_rate = 8.5
print(type(current_reading))
print(type(top_rate))
print(type(customer_id))
print(type(paid_on_time))
```

**Output**

```
<class 'int'>
<class 'float'>
<class 'str'>
<class 'bool'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** stores a rate that has a decimal point.
- **Lines 2 to 5** `type()` reports the kind of the value inside each name, and `print()` shows it. Read `<class 'int'>` as "this is an int".

> <font color='green'>**Result**</font> Our home is described by whole numbers, a decimal rate, a piece of text and yes or no values.

### <font color='green'>Extending it: looks like a number, but is it?</font>

> <font color='purple'>**Are `4810` and `"4810"` the same kind of value?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the quotes turn both a number and the word True into text.

```python
print(type(4810))
print(type("4810"))
print(type(True))
print(type("True"))
```

**Output**

```
<class 'int'>
<class 'str'>
<class 'bool'>
<class 'str'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** show that digits without quotes are an `int`, and the same digits inside quotes are a `str`.
- **Lines 3 and 4** show the same for `True`: without quotes it is a `bool`, inside quotes it is a `str`.

> <font color='green'>**Result**</font> Quotes decide it: anything inside quotes is text, however it looks.

### <font color='purple'>Quiz 1</font>

**Question:** A cell has `meter_note = "8.5"`. What does `print(type(meter_note))` show?

**Options:**
- A) `<class 'float'>`
- B) `<class 'str'>`
- C) `<class 'int'>`
- D) A `NameError`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it would be a float only without the quotes.
- **B)** Correct: the quotes make the value text.
- **C)** Wrong: 8.5 has a decimal point and is also inside quotes.
- **D)** Wrong: `meter_note` was created before it was used.

---

## <font color='blue'>Topic 2: Work Out the Units and the Charges</font> `28 min`

> <font color='purple'>**Meter readings often arrive from a form or a file as text. Can we subtract them as they are?**</font>

### <font color='green'>Example: subtracting two readings that are text</font>

> <font color='purple'>**What happens when both readings are inside quotes?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error, not 250. Common wrong guess: Python sees digits and subtracts.

```python
previous_text = "4560"
current_text = "4810"
print(current_text - previous_text)
```

**Output**

```
TypeError: unsupported operand type(s) for -: 'str' and 'str'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** store the readings as text.
- **Line 3** tries to subtract one text from another. Text has no subtraction, so Python stops with a `TypeError`. The output shows the last line of the error message.

> <font color='green'>**Result**</font> The type decides what we are allowed to do with a value.

### <font color='green'>Extending it: convert the text, then subtract</font>

> <font color='purple'>**How do we turn `"4810"` into the number 4810?**</font>

`int()` makes a whole number, `float()` makes a decimal number and `str()` makes text.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `250`, and its type is `int`.

```python
previous_reading = int(previous_text)
current_reading = int(current_text)
units_used = current_reading - previous_reading
print(units_used)
print(type(units_used))
```

**Output**

```
250
<class 'int'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** convert each text reading to an `int` and store it.
- **Line 3** subtracts the two numbers.
- **Lines 4 and 5** show the answer and its type.

> <font color='green'>**Result**</font> Home C001 used **250 units** this month.

### <font color='green'>Extending it: the same plus sign, two meanings</font>

> <font color='purple'>**What does `+` do with text, and what does it do with numbers?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Poll: "9370 or 45604810?" for the first line. Give learners 30 seconds to respond in chat. Expected: text is joined.

```python
print(previous_text + current_text)
print(previous_reading + current_reading)
```

**Output**

```
45604810
9370
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** joins the two pieces of text end to end.
- **Line 2** adds the two numbers.

> <font color='green'>**Result**</font> No error appears on line 1, which makes this slip hard to notice. Check the type before you calculate.

### <font color='green'>Extending it: the energy charge, slab by slab</font>

> <font color='purple'>**What do 250 units cost on our rate card, and what did the clerk charge?**</font>

A **slab** is a range of units with its own rate. Home C001 has 100 units in the first slab, 100 in the next and $250-200=50$ above that.

$$\boxed{\text{energy charge}=100\times4.5+100\times6.0+(\text{units}-200)\times8.5}$$

This formula works only when the units are above 200.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `1475.0` and `2125.0`. Ask why both show `.0`: a float in the calculation gives a float.

```python
first_part = 100 * 4.5
second_part = 100 * 6.0
third_part = (units_used - 200) * 8.5
energy_charge = first_part + second_part + third_part
print(first_part, second_part, third_part)
print(energy_charge)
print(units_used * 8.5)
```

**Output**

```
450.0 600.0 425.0
1475.0
2125.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** work out the two full slabs with `*`, which multiplies.
- **Line 3** takes the units above 200. The brackets make the subtraction happen before the multiplication.
- **Line 4** adds the three parts.
- **Lines 5 and 6** show the parts and the correct energy charge.
- **Line 7** shows the clerk's method: every unit at the top rate.

> <font color='green'>**Result**</font> The slab rule gives Rs 1,475.0. Charging every unit at Rs 8.50 gives Rs 2,125.0, which is Rs 650 too much.

<p align="center"><img src="images/01_slab_split.png" alt="Energy charge for 250 units. The slab rule adds Rs 450, Rs 600 and Rs 425 to give Rs 1,475; charging every unit at Rs 8.50 gives Rs 2,125." width="900"></p>

### <font color='green'>Extending it: three ways to divide</font>

> <font color='purple'>**How many full hundreds are in 250 units, and how many units are left over?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `2.5`, `2`, `50`. Common wrong guess: `/` gives `2`.

```python
print(units_used / 100)
print(units_used // 100)
print(units_used % 100)
```

**Output**

```
2.5
2
50
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `/` divides and always gives a float.
- **Line 2** `//` keeps only the whole number of times 100 fits (it rounds down).
- **Line 3** `%` gives the remainder, what is left over.

> <font color='green'>**Result**</font> 250 units are 2 full hundreds with 50 left over.

### <font color='green'>Extending it: more conversions, and a printed message</font>

> <font color='purple'>**What do `int()`, `float()` and `str()` do to different values?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `int(8.9)` gives `8`, not `9`, because `int()` drops the decimal part.

```python
print(float("8.5"))
print(int(8.9))
print(float(250))
print("Units used: " + str(units_used))
```

**Output**

```
8.5
8
250.0
Units used: 250
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** turns text with a decimal point into a float.
- **Line 2** turns a float into an int by cutting off the decimal part. It does not round.
- **Line 3** turns a whole number into a float.
- **Line 4** turns the number into text so that `+` can join it to the message.

> <font color='green'>**Result**</font> Convert to a number to calculate, and convert to text to join a message.

> <font color='#b45309'>**Common mistake**</font> `int("8.5")` gives a `ValueError`; use `float("8.5")`. `"Units used: " + units_used` gives a `TypeError`; wrap the number in `str()`.

### <font color='purple'>Quiz 2</font>

**Question:** What does this cell show?

```
a = "120"
b = "30"
print(int(a) + int(b), a + b)
```

**Options:**
- A) `150 150`
- B) `12030 12030`
- C) `150 12030`
- D) A `TypeError`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `a + b` still uses the text values, because `int()` did not change `a` or `b`.
- **B)** Wrong: `int(a) + int(b)` adds two numbers, so it gives 150.
- **C)** Correct: the numbers add to 150 and the two texts join into 12030.
- **D)** Wrong: adding two numbers and joining two texts are both allowed.

---

## <font color='blue'>Topic 3: Ask Yes or No Questions</font> `22 min`

> <font color='purple'>**We have 250 units. Which slab does the home reach, and does it get the Rs 25 off?**</font>

### <font color='green'>Example: comparing a number</font>

> <font color='purple'>**What answer does Python give when we compare two values?**</font>

A **condition** is a question whose answer is `True` or `False`.

| Sign | Meaning | Sign | Meaning |
|:-:|:--|:-:|:--|
| `>` | greater than | `<` | less than |
| `>=` | greater than or equal to | `<=` | less than or equal to |
| `==` | equal to | `!=` | not equal to |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners write four answers first. Expected: `True`, `False`, `True`, `True`.

```python
print(units_used > 200)
print(units_used <= 200)
print(units_used == 250)
print(units_used != 0)
```

**Output**

```
True
False
True
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** asks whether 250 is greater than 200.
- **Line 2** asks whether 250 is 200 or less.
- **Line 3** asks whether the two sides are equal. `==` asks, while `=` stores.
- **Line 4** asks whether the units differ from zero.

> <font color='green'>**Result**</font> Home C001 is above 200 units, so it reaches the top slab. Every comparison answers with a `bool`.

<p align="center"><img src="images/02_homes_by_units.png" alt="Of 120 homes, 1 has units below zero, 18 used 0 to 100 units, 59 used 101 to 200 and 42 used more than 200." width="900"></p>

The same question gives a different answer for different homes. The chart groups all 120 homes by their units. One home shows units below zero, which cannot be right.

### <font color='green'>Extending it: two conditions that must both be true</font>

> <font color='purple'>**Home C001 paid on time and has no old dues. Does it get the Rs 25 off?**</font>

| Word | The answer is `True` when |
|:--|:--|
| `and` | both sides are `True` |
| `or` | at least one side is `True` |
| `not` | it flips `True` to `False` and `False` to `True` |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `True` for C001 and `False` for C002, who paid on time but still has old dues.

```python
paid_on_time = True
has_old_dues = False
print(paid_on_time and not has_old_dues)
has_old_dues = True
print(paid_on_time and not has_old_dues)
```

**Output**

```
True
False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 3** use home C001. `not has_old_dues` is `True`, and `True and True` is `True`.
- **Lines 4 and 5** use home C002's dues. `not has_old_dues` is now `False`, so the whole condition is `False`.

> <font color='green'>**Result**</font> The rebate needs both facts to be in order, so `and` is the right word.

<p align="center"><img src="images/03_rebate_conditions.png" alt="Of 120 homes, 91 paid on time, 100 have no old dues, 84 meet both conditions and 107 meet at least one." width="900"></p>

Across the 120 homes, joining with `and` passes 84 homes, while joining with `or` would pass 107. The wrong word gives the discount to 23 extra homes.

### <font color='green'>Extending it: a range, and a warning sign</font>

> <font color='purple'>**How do we ask "is it in the middle slab?" and "is this reading strange?"**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `False`, `False`, `True`. The home with 640 units is strange, so someone should check its meter.

```python
units_used = 250
print(units_used > 100 and units_used <= 200)
print(units_used < 0 or units_used > 500)
units_used = 640
print(units_used < 0 or units_used > 500)
```

**Output**

```
False
False
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** sets the units back to home C001's 250.
- **Line 2** is the middle slab: above 100 **and** at most 200.
- **Line 3** is the warning: below 0 **or** above 500.
- **Lines 4 and 5** ask the same warning question for a home with 640 units.

> <font color='green'>**Result**</font> `and` narrows a question to a range; `or` catches either kind of problem.

> <font color='#b45309'>**Common mistake**</font> `units_used < 0 or > 500` is a `SyntaxError`. Write a full comparison on both sides of `and` and `or`.

When a condition mixes these words, Python applies `not` first, then `and`, then `or`. Use brackets to make your meaning clear.

### <font color='purple'>Quiz 3</font>

**Question:** `units_used = 100`, `paid_on_time = True` and `has_old_dues = True`. Which condition is `True`?

**Options:**
- A) `units_used > 100`
- B) `paid_on_time and not has_old_dues`
- C) `units_used == 100 and not paid_on_time`
- D) `units_used <= 100 and has_old_dues`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: 100 is equal to 100, not greater than it.
- **B)** Wrong: `not has_old_dues` is `False`, so `and` gives `False`.
- **C)** Wrong: `not paid_on_time` is `False`.
- **D)** Correct: 100 is at most 100, and the home has old dues.

---

## <font color='blue'>Topic 4: Let the Program Choose</font> `28 min`

> <font color='purple'>**We can ask yes or no questions. How does the program act on the answer?**</font>

### <font color='green'>Example: give the rebate only when it is earned</font>

> <font color='purple'>**Home C001's charges before the rebate are $1475+60=1535$ rupees. What does it pay?**</font>

`if` runs the lines under it only when its condition is `True`; `else` covers every other case. Each of these lines ends with a colon `:`, and the lines under it are **indented** (moved right by 4 spaces).

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: "Rebate applied" and `1510.0`. The `else` line does not run.

```python
bill = 1475.0 + 60
has_old_dues = False
if paid_on_time and not has_old_dues:
    bill = bill - 25
    print("Rebate applied")
else:
    print("No rebate")
print(bill)
```

**Output**

```
Rebate applied
1510.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** set the charges before the rebate, and set the dues back to C001's value.
- **Lines 3 to 5** run only when the condition is `True`: take off Rs 25 and say so.
- **Lines 6 and 7** run only when the condition is `False`.
- **Line 8** is not indented, so it runs in both cases.

> <font color='green'>**Result**</font> Home C001 pays Rs 1,510.0.

### <font color='green'>Extending it: three slabs, three branches</font>

> <font color='purple'>**How does one program bill a small, a medium and a large user correctly?**</font>

`elif` means "else, if": it is checked only when every condition above it was `False`. Python runs the **first** branch whose condition is `True` and skips the rest.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask which branch runs for 250. Give learners 30 seconds to respond in chat. Expected: `else`, giving `1475.0`.

```python
units_used = 250
if units_used <= 100:
    energy_charge = units_used * 4.5
elif units_used <= 200:
    energy_charge = 450 + (units_used - 100) * 6.0
else:
    energy_charge = 1050 + (units_used - 200) * 8.5
print(energy_charge)
```

**Output**

```
1475.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 2 and 3** bill a home of at most 100 units at the first rate.
- **Lines 4 and 5** bill 101 to 200 units: Rs 450 for the first 100, then Rs 6.00 for each unit above 100.
- **Lines 6 and 7** bill the rest: Rs 1,050 for the first 200, then Rs 8.50 for each unit above 200.
- **Line 8** prints the charge from whichever branch ran.

> <font color='green'>**Result**</font> One program now bills every slab. For 250 units it gives Rs 1,475.0.

<p align="center"><img src="images/04_branches.png" alt="Energy charge against units. The line has three parts, one per branch: 100 units cost Rs 450, 200 units Rs 1,050 and 250 units Rs 1,475." width="900"></p>

### <font color='green'>Extending it: test the edge of a slab</font>

> <font color='purple'>**Which branch bills exactly 100 units, and which bills 101?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 100 takes the `if` branch, 101 takes `elif`. Then edit line 1 to 100 and run again: it shows `First slab`.

```python
units_used = 101
if units_used <= 100:
    print("First slab")
elif units_used <= 200:
    print("Middle slab")
else:
    print("Top slab")
```

**Output**

```
Middle slab
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** sets a value just past the first edge.
- **Lines 2 and 3** are skipped because 101 is not 100 or less.
- **Lines 4 and 5** run because 101 is at most 200.
- **Lines 6 and 7** are skipped because an earlier branch already ran.

> <font color='green'>**Result**</font> `<=` keeps the edge value inside the lower slab. Always test the values at the edges and just past them.

### <font color='green'>Extending it: the order of the branches</font>

> <font color='purple'>**What goes wrong if we check `units_used > 100` first?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Poll: "Middle slab, Top slab or both?" Give learners 30 seconds to respond in chat. Expected: `Middle slab` only.

```python
units_used = 250
if units_used > 100:
    print("Middle slab")
elif units_used > 200:
    print("Top slab")
else:
    print("First slab")
```

**Output**

```
Middle slab
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 2 and 3** 250 is above 100, so this branch runs.
- **Lines 4 and 5** are never reached: any number above 200 is also above 100.
- **Lines 6 and 7** handle 100 units or fewer.

> <font color='green'>**Result**</font> The program runs without an error and still gives the wrong slab. With `>`, check the largest limit first.

### <font color='green'>Extending it: stop a bad reading</font>

> <font color='purple'>**Home C009 has readings 3150 and then 3120. Should the program bill it?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `-30`, then `Check the meter`. A meter total should not go down in this data, so a person must look.

```python
units_used = 3120 - 3150
print(units_used)
if units_used < 0 or units_used > 500:
    print("Check the meter")
else:
    print("Ready to bill")
```

**Output**

```
-30
Check the meter
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** work out the units, which come out negative.
- **Lines 3 and 4** use the warning condition from the range questions and ask for a check.
- **Lines 5 and 6** would let a normal reading go ahead.

> <font color='green'>**Result**</font> Check the input before billing. Without this test, the first slab would turn -30 units into a negative charge.

### <font color='purple'>Quiz 4</font>

**Question:** What does this cell show?

```
units = 200
if units < 100:
    print("Low")
elif units <= 200:
    print("Medium")
elif units >= 200:
    print("High")
else:
    print("Check")
```

**Options:**
- A) `Medium`
- B) `High`
- C) `Medium` and then `High`
- D) `Check`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: `200 <= 200` is the first `True` condition.
- **B)** Wrong: `200 >= 200` is also `True`, but an earlier branch has already run.
- **C)** Wrong: only one branch of an `if` / `elif` / `else` chain runs.
- **D)** Wrong: `else` runs only when every condition is `False`.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: turn two meter readings into the correct bill. We use each topic once.

> <font color='purple'>**1. What do we store, and as what type?**</font>

The readings arrive as text (`str`). The two payment facts are `bool` values.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `str` for a reading and `bool` for a payment fact.

```python
customer_id = "C001"
previous_text = "4560"
current_text = "4810"
paid_on_time = True
has_old_dues = False
print(type(previous_text), type(paid_on_time))
```

**Output**

```
<class 'str'> <class 'bool'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 5** store home C001's details under clear names (Topic 1).
- **Line 6** checks two of the types before we calculate (Topic 1).

> <font color='purple'>**2. How many units, which slab and what charge?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Let learners say the units, the branch and the charge aloud before anyone runs the cell.

```python
units_used = int(current_text) - int(previous_text)
if units_used <= 100:
    energy_charge = units_used * 4.5
elif units_used <= 200:
    energy_charge = 450 + (units_used - 100) * 6.0
else:
    energy_charge = 1050 + (units_used - 200) * 8.5
print(units_used, energy_charge)
```

**Output**

```
250 1475.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** converts the text readings and subtracts (Topic 2).
- **Lines 2 to 7** choose the slab with a condition and a branch (Topics 3 and 4).
- **Line 8** shows the units and the energy charge.

> <font color='purple'>**3. What is the final bill?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `1475 + 60 - 25`, so Rs 1,510.0.

```python
bill = energy_charge + 60
if paid_on_time and not has_old_dues:
    bill = bill - 25
print("Home " + customer_id + " pays Rs " + str(bill))
```

**Output**

```
Home C001 pays Rs 1510.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** adds the fixed charge.
- **Lines 2 and 3** take off the rebate only when both facts allow it (Topics 3 and 4).
- **Line 4** converts the number to text and prints one clear sentence (Topics 1 and 2).

For another home, change the values in the first cell and run the three cells again. Before billing, run the meter check from Topic 4.

<p align="center"><img src="images/05_final_bill.png" alt="Final bill for home C001: Rs 2,160 with every unit at Rs 8.50, against Rs 1,510 with the slab rule." width="900"></p>

### <font color='green'>Outcome</font>

| Home C001, 250 units | Rs 8.50 on every unit | Slab rule |
|:--|:-:|:-:|
| Energy charge | Rs 2,125 | Rs 1,475 |
| Fixed charge | Rs 60 | Rs 60 |
| Rebate | Rs 25 off | Rs 25 off |
| Final bill | Rs 2,160 | Rs 1,510 |

> <font color='green'>**Therefore,**</font> a program that stores the readings, converts them, asks clear conditions and takes the right branch bills home C001 Rs 1,510, which is Rs 650 less than the hand calculation. It is only as correct as its rules, so test the edges of every slab.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: the energy charge for 250 units is Rs 1,475. Rs 1,500 is every unit at Rs 6.00.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Run cells and name variables | Run with Shift + Enter; `=` stores a value under a clear name |
| Identify types | `type()` tells you `int`, `float`, `str` or `bool`; quotes make text |
| Convert and calculate | `int()`, `float()`, `str()` convert; convert text before doing arithmetic |
| Build conditions | Comparisons give `True` or `False`; join them with `and`, `or`, `not` |
| Choose a path | `if` / `elif` / `else` runs the first true branch, so order matters |
| **Practical value** | You can turn an everyday rule, such as a bill, a discount or an eligibility check, into a program that applies it the same way every time |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
