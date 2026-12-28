# <font color='#1d4ed8'>Lecture Script: Loops & Functions</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Repeat a step | Repeat a step with a for loop over a range and over a list | 24 |
| 2 | Visit every record | Loop over a list of dictionaries and read a value from each record | 22 |
| 3 | Decide inside the loop | Use an if inside a loop to count, total and pick items | 28 |
| 4 | Write the rule once | Write a function with def, parameters and return<br>Use a function inside a loop to process every record | 34 |
| — | Closing: Outcome & Summary | | 12 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: let everyone run every cell. Spend the most time on the `if` inside the loop (Topic 3) and on `return` (Topic 4); keep the `range()` cells quick.
> Watch the indentation: it decides what the loop repeats.

---

## <font color='blue'>Scenario</font>

Picture a Meesho-style reselling app. Resellers share products with their customers and place the orders. Every morning an order desk checks the list before the parcels are packed.

Divya works the desk. Her list has 120 orders, and one rule she must apply to each of them: **an order under Rs 500 pays Rs 40 shipping; an order of Rs 500 or more ships free.**

The order value is the price of one piece times the number of pieces. This is the top of her list.

- **RD-1001** Farah: kurti set, Rs 349, 1 piece
- **RD-1002** Gopal: steel bottle, Rs 220, 2 pieces
- **RD-1003** Heena: bedsheet, Rs 599, 1 piece
- **RD-1004** Irfan: kitchen mat, Rs 250, 2 pieces
- and 116 more orders

> <font color="red">**🎯 Instructor Note**</font> The company is only the setting: the orders, people, prices and the shipping rule are invented for teaching, and we make no claim about it.
> The 120 orders are in `data/reseller_orders.csv`; learners type the six they need. Outputs were checked with Python 3.12 in a notebook that keeps its values from cell to cell.

---

## <font color='blue'>Problem Statement</font>

The list is long and Divya is in a hurry. At RD-1004, a kitchen mat order of exactly Rs 500, she thinks "close enough" and adds Rs 40 shipping. Irfan's customer is charged for shipping that the rule says is free, and cancels the order.

Checking 120 orders by eye means 120 chances for the same slip. A computer can repeat a check without getting tired, if we write the check once and tell it to go through the list.

> <font color='purple'>**How do we check every order on the list with the same shipping rule, written only once?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Three orders are worth Rs 450, Rs 500 and Rs 620. Shipping is charged below Rs 500. How many of the three pay shipping?" Give learners 30 seconds to respond in chat.
> Do not reveal the answer yet; it is revealed in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep writing Python in Google Colab, and we use the lists, dictionaries and `if` you already know.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `for`, `range()` | repeat a step for every number or every item |
| 2 | `for` over a list of dictionaries | read a value from every record |
| 3 | `if` inside `for`, a counter, a running total | count, add up and pick |
| 4 | `def`, parameters, `return` | write a rule once and use it for every record |

---

## <font color='blue'>How: Walking Through the Order Desk</font>

```mermaid
flowchart LR
    A["Topic 1<br>Repeat a step"] --> B["Topic 2<br>Visit every record"]
    B --> C["Topic 3<br>Decide inside the loop"]
    C --> D["Topic 4<br>Write the rule once"]
    D --> E["Closing<br>Same rule for every order"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Repeat a Step</font> `24 min`

Last session you kept records in a list, and before that you made a program choose with `if`. Divya has to repeat the same check many times, and so far we have only run a step once.

> <font color='purple'>**How do we ask Python to do the same step again and again?**</font>

### <font color='green'>Example: print a label for each of 3 parcels</font>

> <font color='purple'>**What does a loop print for three parcels?**</font>

A **loop** repeats the lines inside it. `for` takes one value at a time, and the lines that belong to the loop are **indented**. `range(3)` gives the numbers $0$, $1$ and $2$.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three lines, numbered 0, 1 and 2. Common wrong guess: 1, 2 and 3.

```python
for parcel in range(3):
    print("Label for parcel", parcel)
```

**Output**

```
Label for parcel 0
Label for parcel 1
Label for parcel 2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `parcel` is a name for the current value. It is $0$ the first time, $1$ the second time and $2$ the third time. The colon `:` ends the line.
- **Line 2** The four spaces mark this line as part of the loop, so it runs three times.

> <font color='green'>**Result**</font> `range(3)` gives three values, starting at $0$, just like indexes in a list.

### <font color='green'>Extending it: choose where the count starts</font>

> <font color='purple'>**How do we number the parcels 1, 2 and 3?**</font>

`range(start, stop)` starts at `start` and stops **before** `stop`, like a slice.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 1, 2 and 3. Ask: why is 4 missing? The stop value is left out.

```python
for parcel in range(1, 4):
    print("Label for parcel", parcel)
```

**Output**

```
Label for parcel 1
Label for parcel 2
Label for parcel 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** starts at $1$ and stops before $4$.
- **Line 2** prints each label.

> <font color='green'>**Result**</font> `range(1, 4)` gives $1, 2, 3$: the stop is never included.

### <font color='green'>Extending it: loop over a list</font>

> <font color='purple'>**How do we visit every item that is already in a list?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: one line per item, in list order. Ask: what is `item` on the third pass? `bedsheet`.

```python
items = ["kurti set", "steel bottle", "bedsheet",
         "kitchen mat", "phone cover", "hair clips"]
for item in items:
    print("Pack:", item)
```

**Output**

```
Pack: kurti set
Pack: steel bottle
Pack: bedsheet
Pack: kitchen mat
Pack: phone cover
Pack: hair clips
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** keep six item names in a list.
- **Line 3** `item` is each list value in turn, from the first to the last.
- **Line 4** runs once per item.

> <font color='green'>**Result**</font> A `for` over a list needs no counting: it goes through every item once, in order.

### <font color='green'>Extending it: keep a running total</font>

> <font color='purple'>**The six order values are Rs 349, 440, 599, 500, 600 and 180. How do we add them up?**</font>

We start a total at $0$ **before** the loop. Inside the loop, `total = total + value` reads the old total, adds the value and stores the new total under the same name.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners predict the last line first. Expected: the totals grow, and the last one is 2668. Give learners 30 seconds to respond in chat.

```python
values = [349, 440, 599, 500, 600, 180]
total = 0
for value in values:
    total = total + value
    print(value, total)
print("Total:", total)
```

**Output**

```
349 349
440 789
599 1388
500 1888
600 2488
180 2668
Total: 2668
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** the total starts at $0$, outside the loop.
- **Lines 3 and 4** each pass adds one value to the total.
- **Line 5** is indented, so it runs every pass and shows the total so far.
- **Line 6** is not indented, so it runs once, after the loop has finished.

> <font color='green'>**Result**</font> A loop can build up an answer one value at a time. The final total is Rs 2,668.

<p align="center"><img src="images/01_running_total.png" alt="Bar chart of the six order values 349, 440, 599, 500, 600 and 180 with a line for the running total that grows to 2668" width="900"></p>

### <font color='green'>Extending it: range and a position</font>

> <font color='purple'>**How do we use `range()` to read the first three items by position?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: positions 0, 1, 2 with the first three items. This joins last session's index with today's loop.

```python
for position in range(3):
    print(position, items[position])
```

**Output**

```
0 kurti set
1 steel bottle
2 bedsheet
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `position` takes the values $0$, $1$ and $2$.
- **Line 2** uses each value as an index into `items`.

> <font color='green'>**Result**</font> `range()` can make the indexes that a list needs.

> <font color='#b45309'>**Common mistake**</font> A loop line with nothing indented under it is an error. Python stops with `IndentationError: expected an indented block after 'for' statement on line 1`. Indent the lines that should repeat.

### <font color='purple'>Quiz 1</font>

**Question:** What does this cell show?

```
total = 0
for n in range(1, 4):
    total = total + n
print(total)
```

**Options:**
- A) `10`
- B) `3`
- C) `1`, `2` and `3` on three lines
- D) `6`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: that adds $1+2+3+4$, but the stop value $4$ is not included.
- **B)** Wrong: $3$ is only the last value of `n`; the total adds all of them.
- **C)** Wrong: `print` is outside the loop, so it runs once and shows one number.
- **D)** Correct: $1+2+3=6$.

---

## <font color='blue'>Topic 2: Visit Every Record</font> `22 min`

> <font color='purple'>**Divya's list is not plain numbers: every order is a record with an id, a reseller, an item, a price and a quantity. How do we loop over those?**</font>

### <font color='green'>Example: read two values from every record</font>

> <font color='purple'>**How do we print the id and the item of every order?**</font>

Each order is a dictionary, and the list holds all of them. In `for order in orders`, `order` is one whole dictionary each time, so `order["id"]` reads one value from it.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: six lines, one per order. Ask what `order` is on the second pass: the dictionary for RD-1002.

```python
orders = [
    {"id": "RD-1001", "reseller": "Farah", "item": "kurti set", "price": 349, "qty": 1},
    {"id": "RD-1002", "reseller": "Gopal", "item": "steel bottle", "price": 220, "qty": 2},
    {"id": "RD-1003", "reseller": "Heena", "item": "bedsheet", "price": 599, "qty": 1},
    {"id": "RD-1004", "reseller": "Irfan", "item": "kitchen mat", "price": 250, "qty": 2},
    {"id": "RD-1005", "reseller": "Jaya", "item": "phone cover", "price": 120, "qty": 5},
    {"id": "RD-1006", "reseller": "Kiran", "item": "hair clips", "price": 45, "qty": 4},
]
for order in orders:
    print(order["id"], order["item"])
```

**Output**

```
RD-1001 kurti set
RD-1002 steel bottle
RD-1003 bedsheet
RD-1004 kitchen mat
RD-1005 phone cover
RD-1006 hair clips
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 8** type the first six orders from the file into a list of dictionaries.
- **Line 9** `order` is the whole record, one at a time.
- **Line 10** reads two values from it by their keys.

> <font color='green'>**Result**</font> The loop visits each record, and the keys pick the values we want.

### <font color='green'>Extending it: work out a value for every record</font>

> <font color='purple'>**What is each order worth, price times quantity?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners write the six values first. Expected: 349, 440, 599, 500, 600, 180, the same numbers as the running-total list.

```python
for order in orders:
    value = order["price"] * order["qty"]
    print(order["id"], value)
```

**Output**

```
RD-1001 349
RD-1002 440
RD-1003 599
RD-1004 500
RD-1005 600
RD-1006 180
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** multiplies two values from the same record and keeps the answer in `value`.
- **Line 3** shows the id and the value.

> <font color='green'>**Result**</font> A calculation inside the loop is done again for every record, with that record's own values.

### <font color='green'>Extending it: add up a value from every record</font>

> <font color='purple'>**What is the total of all six orders?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 2668, the same as the list of values in Topic 1.

```python
total = 0
for order in orders:
    total = total + order["price"] * order["qty"]
print(total)
```

**Output**

```
2668
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** starts the total at $0$ before the loop.
- **Lines 2 and 3** add each order's value to the total.
- **Line 4** shows it once, after the loop.

> <font color='green'>**Result**</font> Records give the same total as the plain list, and we can still see which order each number came from.

### <font color='green'>Extending it: a key that is not there</font>

> <font color='purple'>**What if we ask for a key the records do not have?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a `KeyError` on the very first record. Colab shows a longer message; read its last line.

```python
for order in orders:
    print(order["cost"])
```

**Output**

```
KeyError: 'cost'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** asks every record for `cost`, but the keys are `id`, `reseller`, `item`, `price` and `qty`.

> <font color='green'>**Result**</font> The loop stops at the first record that fails, and the error names the missing key.

> <font color='#b45309'>**Common mistake**</font> Writing `order[0]` inside the loop fails too: `order` is a dictionary, so it needs a key, not an index.

### <font color='purple'>Quiz 2</font>

**Question:** What does this cell show?

```
stock = [{"name": "mug", "qty": 3}, {"name": "pen", "qty": 5}]
total = 0
for line in stock:
    total = total + line["qty"]
print(total)
```

**Options:**
- A) `8`
- B) `5`
- C) `2`
- D) A `TypeError`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: $3+5=8$, one `qty` from each record.
- **B)** Wrong: $5$ is only the last record's quantity; the total keeps all of them.
- **C)** Wrong: $2$ is the number of records, which the code never counts.
- **D)** Wrong: `line["qty"]` is a number, so adding it to `total` is fine.

---

## <font color='blue'>Topic 3: Decide Inside the Loop</font> `28 min`

> <font color='purple'>**Divya's rule is not "every order": only orders under Rs 500 pay shipping. How do we make the loop act on some orders only?**</font>

### <font color='green'>Example: count the orders that pay shipping</font>

> <font color='purple'>**How many of the six orders are under Rs 500?**</font>

An `if` inside the loop is tested again on every pass. The line under the `if` is indented one level more, so it runs only when the test is `True`. A **counter** starts at $0$ before the loop and grows by $1$ each time.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners decide for each order first: 349, 440, 599, 500, 600, 180. Expected: 3. Common wrong guess: 4, counting the order of exactly Rs 500.

```python
paying = 0
for order in orders:
    value = order["price"] * order["qty"]
    if value < 500:
        paying = paying + 1
print(paying)
```

**Output**

```
3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** the counter starts at $0$.
- **Line 3** works out this order's value.
- **Lines 4 and 5** add $1$ only when the value is below $500$.
- **Line 6** shows the count once, after the loop.

> <font color='green'>**Result**</font> Three orders pay shipping: RD-1001, RD-1002 and RD-1006.

<p align="center"><img src="images/02_orders_vs_rule.png" alt="Bar chart of the six order values with a dashed line at Rs 500; three orders below the line pay shipping and three at or above it ship free" width="900"></p>

### <font color='green'>Extending it: total the shipping fees</font>

> <font color='purple'>**How much shipping does the desk collect on these six orders?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 120, which is three orders at Rs 40.

```python
shipping_total = 0
for order in orders:
    value = order["price"] * order["qty"]
    if value < 500:
        shipping_total = shipping_total + 40
print(shipping_total)
```

**Output**

```
120
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** the total starts at $0$.
- **Lines 4 and 5** add Rs $40$ only for an order under Rs $500$.

> <font color='green'>**Result**</font> The same `if` can add up a total instead of counting. Shipping comes to Rs 120.

### <font color='green'>Extending it: pick the free-shipping orders</font>

> <font color='purple'>**Which orders ship free? We want their ids in a list.**</font>

We start with an empty list `[]`, and `append()` adds an id each time the test passes.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three ids. Ask: what changed in the test? `>=` instead of `<`.

```python
free_ids = []
for order in orders:
    value = order["price"] * order["qty"]
    if value >= 500:
        free_ids.append(order["id"])
print(free_ids)
```

**Output**

```
['RD-1003', 'RD-1004', 'RD-1005']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** starts with an empty list.
- **Lines 4 and 5** keep the id of every order worth Rs $500$ or more.

> <font color='green'>**Result**</font> An `if` plus `append()` picks the items we want and keeps them.

### <font color='green'>Extending it: the order of exactly Rs 500</font>

> <font color='purple'>**What if Divya had used `<=` instead of `<`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 4. The kitchen mat order, worth exactly 500, is now counted. This is the slip from the Problem Statement.

```python
paying = 0
for order in orders:
    value = order["price"] * order["qty"]
    if value <= 500:
        paying = paying + 1
print(paying)
```

**Output**

```
4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** `<=` is also `True` when the value equals $500$.

> <font color='green'>**Result**</font> One character moves the boundary. Test the value that sits exactly on the line.

> <font color='#b45309'>**Common mistake**</font> Indenting `paying = paying + 1` under the `for` but not under the `if` counts every order, so it shows 6. Writing `paying = 0` inside the loop resets the counter on every pass, so it shows 1: only the last order, RD-1006, is still counted.

### <font color='green'>Extending it: pick the biggest order</font>

> <font color='purple'>**Which order is worth the most?**</font>

We keep the best value so far and replace it whenever a bigger one comes along.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `RD-1005 600`. RD-1003 is worth 599, so it is a close second.

```python
biggest = 0
biggest_id = ""
for order in orders:
    value = order["price"] * order["qty"]
    if value > biggest:
        biggest = value
        biggest_id = order["id"]
print(biggest_id, biggest)
```

**Output**

```
RD-1005 600
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** start with a value that any order beats, and an empty id.
- **Lines 5 to 7** when this order is bigger, remember its value and its id.

> <font color='green'>**Result**</font> The loop remembers the best order so far, and the last one it keeps is the biggest.

### <font color='green'>Extending it: count both sides</font>

> <font color='purple'>**How do we count the paying and the free orders in one loop?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `3 3`. Ask: why must the two counts add up to 6? Every order takes exactly one side.

```python
paying = 0
free = 0
for order in orders:
    value = order["price"] * order["qty"]
    if value < 500:
        paying = paying + 1
    else:
        free = free + 1
print(paying, free)
```

**Output**

```
3 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 5 and 6** count an order that pays.
- **Lines 7 and 8** `else` counts every other order.

> <font color='green'>**Result**</font> `if` and `else` inside a loop send each record to exactly one side.

### <font color='purple'>Quiz 3</font>

**Question:** What does this cell show?

```
sizes = [4, 9, 12, 7, 15]
count = 0
for s in sizes:
    if s > 8:
        count = count + 1
print(count)
```

**Options:**
- A) `5`
- B) `15`
- C) `3`
- D) `36`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: $5$ is the number of items; only some pass the test.
- **B)** Wrong: $15$ is the biggest size, but the code counts, it does not pick the biggest.
- **C)** Correct: $9$, $12$ and $15$ are above $8$, so the counter grows three times.
- **D)** Wrong: $36=9+12+15$ would need `count = count + s`.

---

## <font color='blue'>Topic 4: Write the Rule Once</font> `34 min`

> <font color='purple'>**The shipping rule is now typed in several loops. If the desk moves the limit from Rs 500, we must find and change every one. How do we write it once?**</font>

### <font color='green'>Example: the shipping rule as a function</font>

> <font color='purple'>**How do we give the rule a name and ask for it with any order value?**</font>

A **function** is a named set of steps. `def` creates it. The name in the brackets is a **parameter**: a placeholder for the value we hand in. `return` hands the answer back to the line that called the function.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 40, 0 and 0. Defining the function prints nothing; each call prints one answer.

```python
def shipping_fee(amount):
    if amount < 500:
        return 40
    else:
        return 0

print(shipping_fee(349))
print(shipping_fee(500))
print(shipping_fee(599))
```

**Output**

```
40
0
0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `def` names the function `shipping_fee`, with one parameter, `amount`.
- **Lines 2 to 5** the indented lines are the rule. `return` ends the function and gives back the fee.
- **Lines 7 to 9** **call** the function: the number in the brackets becomes `amount`.

> <font color='green'>**Result**</font> The rule is written once, and the order on the boundary, Rs 500, ships free.

<p align="center"><img src="images/03_fee_function.png" alt="Step chart of shipping fee against order value: Rs 40 up to Rs 499 and Rs 0 from Rs 500, with the six sample orders marked" width="900"></p>

### <font color='green'>Extending it: a function with two parameters</font>

> <font color='purple'>**Can a function take the price and the quantity and give back the order value?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 349 and 600. Values are matched to parameters in the order written.

```python
def order_value(price, qty):
    return price * qty

print(order_value(349, 1))
print(order_value(120, 5))
```

**Output**

```
349
600
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** two parameters, separated by a comma.
- **Line 2** the function returns the product.
- **Lines 4 and 5** the first number goes to `price` and the second to `qty`.

> <font color='green'>**Result**</font> A function can take several values and give one answer back.

### <font color='green'>Extending it: the order of the values matters</font>

> <font color='purple'>**What if we hand in the values the wrong way round?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 299, then -299. Python does not warn: it trusts the order.

```python
def after_coupon(price, coupon):
    return price - coupon

print(after_coupon(349, 50))
print(after_coupon(50, 349))
```

**Output**

```
299
-299
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** subtracts the coupon from the price.
- **Line 4** the price is first and the coupon second.
- **Line 5** swapped: it works out $50-349$.

> <font color='green'>**Result**</font> Values go to parameters by position. A swap gives a wrong answer with no error.

### <font color='green'>Extending it: return is not print</font>

> <font color='purple'>**What if a function shows the answer with `print` instead of `return`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `40`, then `None`. The function shows 40 but gives nothing back.

```python
def fee_shown(value):
    print(40)

answer = fee_shown(349)
print(answer)
```

**Output**

```
40
None
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** shows $40$ on the screen. That is all it does.
- **Line 4** the call prints $40$, and `answer` gets `None`, Python's word for "no value".
- **Line 5** shows `None`.

> <font color='green'>**Result**</font> `print` only shows a value. `return` hands it back so the program can use it.

> <font color='#b45309'>**Common mistake**</font> A function without `return` gives back `None`, so a total such as `total + fee_shown(349)` stops with a `TypeError`.

### <font color='green'>Extending it: use the functions inside a loop</font>

> <font color='purple'>**How do we work out the fee and the amount to pay for every order?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Learners predict RD-1004 first. Expected: 500, no fee. Each record also gets two new keys, as in last session's dictionaries.

```python
for order in orders:
    value = order_value(order["price"], order["qty"])
    order["fee"] = shipping_fee(value)
    order["payable"] = value + order["fee"]
    print(order["id"], order["payable"])
```

**Output**

```
RD-1001 389
RD-1002 480
RD-1003 599
RD-1004 500
RD-1005 600
RD-1006 220
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** calls `order_value` with this record's price and quantity.
- **Line 3** calls `shipping_fee` and stores the fee in the record.
- **Line 4** adds the fee to the value and stores the amount to pay.
- **Line 5** shows the id and the amount.

> <font color='green'>**Result**</font> Every record now carries its own fee and amount, from one rule written once.

### <font color='green'>Extending it: total the amounts to pay</font>

> <font color='purple'>**What does the desk collect for these six orders?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 2788, which is the order values (2668) plus the shipping (120).

```python
payable_total = 0
for order in orders:
    payable_total = payable_total + order["payable"]
print(payable_total)
```

**Output**

```
2788
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 2 and 3** read the `payable` value that the last cell stored in each record.

> <font color='green'>**Result**</font> The desk collects Rs 2,788: Rs 2,668 for the goods and Rs 120 for shipping.

### <font color='purple'>Quiz 4</font>

**Question:** What does this cell show?

```
def double(n):
    print(n * 2)
result = double(4)
print(result)
```

**Options:**
- A) `8` only
- B) `8`, then `None`
- C) `4`
- D) `8`, then `8`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the last line prints `result` as well, so there are two lines.
- **B)** Correct: the call prints $8$; the function has no `return`, so `result` is `None`.
- **C)** Wrong: $4$ is the value handed in, and it is never printed.
- **D)** Wrong: `result` would be $8$ only if the function used `return n * 2`.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to Divya and her list. We want every order checked with the same shipping rule, written once.

> <font color='purple'>**1. Can one loop use the functions and the `if` together to check every order?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `120 ['RD-1003', 'RD-1004', 'RD-1005']`. Let learners name the topic behind each line before running.

```python
shipping_total = 0
free_ids = []
for order in orders:
    value = order_value(order["price"], order["qty"])
    fee = shipping_fee(value)
    if fee > 0:
        shipping_total = shipping_total + fee
    else:
        free_ids.append(order["id"])
print(shipping_total, free_ids)
```

**Output**

```
120 ['RD-1003', 'RD-1004', 'RD-1005']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** visits every record (Topics 1 and 2).
- **Lines 4 and 5** call the two functions for this record (Topic 4).
- **Lines 6 and 7** total the fees with an `if` inside the loop (Topic 3).
- **Lines 8 and 9** `else` picks the free orders into a list (Topic 3).

> <font color='purple'>**2. What about the three orders from the poll?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: three lines, with fees 40, 0 and 0. Only the Rs 450 order pays.

```python
for value in [450, 500, 620]:
    print(value, shipping_fee(value))
```

**Output**

```
450 40
500 0
620 0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** loops over a list of three values (Topic 1).
- **Line 2** asks the same function about each one (Topic 4).

<p align="center"><img src="images/04_all_120_orders.png" alt="All 120 order values sorted from smallest to largest with a line at Rs 500; 60 orders below it pay shipping and 60 at or above it ship free" width="900"></p>

The desk's list in the file has 120 orders. We typed six, but the same loop and the same functions work for all of them: 60 of the 120 pay shipping, which is Rs 2,400 in total.

<p align="center"><img src="images/05_clerk_vs_function.png" alt="Shipping collected on the six sample orders: Rs 160 when the Rs 500 order is wrongly charged, Rs 120 with the rule written once" width="900"></p>

### <font color='green'>Outcome</font>

| Six sample orders | Checked by eye | Loop and functions |
|:--|:-:|:-:|
| Shipping collected | Rs 160 | Rs 120 |
| RD-1004, worth exactly Rs 500 | charged Rs 40 | ships free |
| Applying the rule to all 120 orders | decided by hand 120 times | written once, run 120 times |

> <font color='green'>**Therefore,**</font> loop over the records, use an `if` to count, total or pick, and keep the rule in one function. The same rule then runs on every order. The function is only as good as the rule, so test the order that sits exactly on the boundary.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: 1. Only the Rs 450 order pays; Rs 500 and Rs 620 are not below Rs 500.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Repeat a step with a loop | `for` over a `range()` or over a list; the indented lines repeat |
| Loop over records | `order` is one whole dictionary each pass; read values by key |
| Use an `if` inside a loop | count, total and pick: start the counter, total or list before the loop |
| Write a function | `def` with parameters; `return` hands the answer back |
| Use a function inside a loop | call the function for each record and store or add up what it returns |
| **Practical value** | You can check, total and sort any list of records with one loop and one rule |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
