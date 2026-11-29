# <font color='#1d4ed8'>Lecture Script: Variables and Condition Logic in Colab</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Run cells and name the order values | Write and run code in a notebook cell, separating code cells from markdown cells<br>Write a script that stores values in named variables following Python naming conventions | 28 |
| 2 | Know each value's type and change it | Classify a value as int, float, str or bool<br>Convert a value between string, integer and float types | 25 |
| 3 | Calculate and compare | Compute a result using arithmetic operators, including integer division and modulo<br>Construct a boolean expression using comparison and logical operators | 27 |
| 4 | Let the code decide the fee | Implement branching logic for a stated business rule using if/elif/else | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> This is the first coding session, so type each cell live and let learners run it too. Keep type names quick in Topic 2.
> Spend the time on running cells, conversion, `//` and `%`, and the order of conditions in Topic 4.

---

## <font color='blue'>Scenario</font>

A new team member at a BigBasket-style grocery delivery app has to prepare the checkout bill for one order.

> **Checkout slip: order G1001**
> Rice: Rs 250
> Cooking oil: Rs 199
> Member: No

**The store's delivery fee rule**, checked from top to bottom (the cart total is the sum of the item prices):

1. A cart of Rs 500 or more gets free delivery. A member also gets free delivery from Rs 300.
2. Otherwise, a cart of Rs 200 or more pays Rs 25.
3. Otherwise, the cart pays Rs 50.

> <font color="red">**🎯 Instructor Note**</font> BigBasket is only the setting; do not claim it uses this rule or data. The 120 orders in `data/grocery_orders.csv` are invented for teaching.
> Learners type single-order values into cells by hand; they do not open the file in code. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

The order form sends each price to the checkout as text. The team member joins the two prices with `+` and trusts the answer. The bill for rice and oil shows **Rs 2,50,199**. The shopper is shocked, cancels the order and stops trusting the app.

> <font color='purple'>**How do we write a checkout notebook that reads the order values correctly, calculates the bill and charges the right delivery fee?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The prices arrive as `"250"` and `"199"`. What does `"250" + "199"` give: 449, 250199 or an error?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We write Python in **Google Colab**, a notebook that runs in the web browser. Open `colab.research.google.com`, sign in with a Google account and choose **File > New notebook in Drive** (some versions of the menu say **New notebook**).

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | code cell, text cell, `print`, `=` | run code, write notes, show and store values |
| 2 | `type`, `int`, `float`, `str` | find the type of a value and change it |
| 3 | `+ - * / // %`, `== != > < >= <=`, `and or not` | calculate, then ask true or false questions |
| 4 | `if`, `elif`, `else` | run different lines for different cases |

---

## <font color='blue'>How: Walking Through the Checkout Desk</font>

```mermaid
flowchart LR
    A["Topic 1<br>Run cells and name values"] --> B["Topic 2<br>Types and conversion"]
    B --> C["Topic 3<br>Calculate and compare"]
    C --> D["Topic 4<br>Decide the fee"]
    D --> E["Closing<br>Correct bill"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Run Cells and Name the Order Values</font> `28 min`

> <font color='purple'>**Before we can fix the bill, where do we write code, and how does the notebook remember a price?**</font>

Last session you saw that an AI chat tool can answer the same prompt in different ways. Today you write exact instructions in Python: with the same values, the cells in this lecture give the same result every time.

A Colab notebook is a page made of **cells**. A **code cell** holds Python that the computer runs. Add one with **+ Code**, then click its run button or press **Shift + Enter** (run and move to the next cell). **Ctrl + Enter** (**Cmd + Enter** on a Mac) runs it and stays.

### <font color='green'>Example: the first code cell</font>

> <font color='purple'>**How do we make the notebook show a message and add two prices?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the message, then 449. The first run can take a few seconds while Colab connects.

```python
print("Welcome to the order desk")
print(250 + 199)
```

**Output**

```
Welcome to the order desk
449
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `print` shows whatever is inside the brackets. Text is written inside quotes.
- **Line 2** Python adds the two numbers first, and `print` shows the answer.

> <font color='green'>**Result**</font> The output appears directly under the cell: the message and the total 449. A number such as `[1]` beside the cell shows the order in which cells were run.

### <font color='green'>Extending it: what shows without print?</font>

> <font color='purple'>**If a cell has two sums and no `print`, how many answers appear?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: only 101. Common guess: both 449 and 101.

```python
250 + 199
100 + 1
```

**Output**

```
101
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Python works out 449 but shows nothing, because this is not the last line.
- **Line 2** Colab shows the value of the last line of a cell.

> <font color='green'>**Result**</font> Only 101 appears. Use `print` whenever you want to see a value, wherever the line is.

### <font color='green'>Extending it: notes in a text cell</font>

> <font color='purple'>**How do we tell a reader what the notebook is for, without running it as code?**</font>

Click **+ Text**, type the lines below, then press **Shift + Enter**. A text cell uses **Markdown**, a simple way to format text.

```markdown
# Order desk notebook
This notebook prepares the bill for **order G1001**.
- Rice: Rs 250
- Cooking oil: Rs 199
```

| In a text cell you type | The reader sees |
|:--|:--|
| `# Order desk notebook` | a large heading |
| `**order G1001**` | **order G1001** in bold |
| `- Rice: Rs 250` | a bullet point |

#### <font color='#c2410c'>Logic Explanation</font>

| | Code cell | Text cell (Markdown) |
|:--|:--|:--|
| Holds | Python instructions | headings and notes for people |
| When you press Shift + Enter | the code runs | the text is formatted |
| Add it with | **+ Code** | **+ Text** |

> <font color='green'>**Result**</font> Code cells do the work and text cells explain it. Keep them separate: a plain sentence typed in a code cell normally causes an error.

### <font color='green'>Example: storing prices in variables</font>

> <font color='purple'>**How do we give each price a name and use the name later?**</font>

A **variable** is a name that refers to a value. The sign `=` means "store the value on the right under the name on the left".

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Cart total: 449`. Ask which lines show nothing, and why.

```python
rice_price = 250
oil_price = 199
cart_total = rice_price + oil_price
print("Cart total:", cart_total)
```

**Output**

```
Cart total: 449
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Store the two prices under the names `rice_price` and `oil_price`.
- **Line 3** Adds the stored values and stores the answer as `cart_total`.
- **Line 4** Prints the label and then the value. The comma puts a space between them. The name has no quotes, so Python shows its value.

> <font color='green'>**Result**</font> The cart total is 449. These names stay available to later cells in the same session.

### <font color='green'>Extending it: the price of oil changes</font>

> <font color='purple'>**If `oil_price` becomes 210, does `cart_total` change on its own?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 449 first, then 460. Common guess: 460 both times.

```python
oil_price = 210
print("Cart total:", cart_total)
cart_total = rice_price + oil_price
print("Cart total:", cart_total)
```

**Output**

```
Cart total: 449
Cart total: 460
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The name `oil_price` now refers to 210. The old value 199 is replaced.
- **Line 2** `cart_total` still holds the earlier answer.
- **Lines 3 and 4** Calculate again, store the new answer and show it.

> <font color='green'>**Result**</font> A variable changes only when a line assigns it again. Python runs lines in order and does not redo earlier calculations.

### <font color='green'>Extending it: naming a variable</font>

> <font color='purple'>**Which names does Python accept, and which names help a reader?**</font>

| Name | Verdict | Reason |
|:--|:--|:--|
| `cart_total` | good | lower case, words joined by `_`, clear meaning |
| `item2_price` | allowed | a digit is fine after the first character |
| `x` | allowed, unclear | says nothing about the value |
| `CartTotal` | allowed, not the convention | variable names are written in lower case |
| `2nd_item` | error | a name cannot start with a digit |
| `cart total` | error | a name cannot contain a space |
| `cart-total` | error as a name | `-` means minus |
| `class` | error | a word Python keeps for itself, like `if` and `else` |

Rules are enforced by Python. Conventions are habits that Python programmers follow: lower case, `_` between words, and meaningful names. Do not name a variable `print`, because it hides the tool of that name.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error before anything is stored. Colab shows extra lines; read the last one.

```python
2nd_item = 199
```

**Output** (last line of the error)

```
SyntaxError: invalid decimal literal
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Python reads the starting `2` as a number, so the rest of the name makes no sense to it.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error, because the capital C makes a different name. Common guess: 460.

```python
print(Cart_total)
```

**Output** (last line of the error)

```
NameError: name 'Cart_total' is not defined
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Asks for `Cart_total`. Only `cart_total` was stored.

> <font color='green'>**Result**</font> Names are case-sensitive. A `NameError` means Python does not know that name, so check the spelling and whether its cell has run.

### <font color='green'>Extending it: Restart and run all</font>

> <font color='purple'>**A notebook worked yesterday. Why can it fail today?**</font>

A notebook has two cells. The top cell is shown below. The cell under it is `amount_to_pay = 474`. The writer ran the lower cell first and then the top cell, so it worked. Now choose **Runtime > Restart session and run all**: Colab forgets every variable, then runs the cells from top to bottom.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Demonstrate with the two cells. Expected: the top cell fails after the restart, and the run stops there.
> Check the menu label in live Colab before class; if it differs, use the Runtime item that restarts and runs all cells.

```python
print("Pay:", amount_to_pay)
```

**Output** (last line of the error)

```
NameError: name 'amount_to_pay' is not defined
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Uses `amount_to_pay` before any cell above it has stored the value.

The fix is to store the value above the line that uses it.

```python
amount_to_pay = 474
print("Pay:", amount_to_pay)
```

**Output**

```
Pay: 474
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores the value first.
- **Line 2** Uses it afterwards, so the order is correct.

> <font color='green'>**Result**</font> Before you share a notebook, use **Restart session and run all**. If it finishes without errors, the cells work in the order a reader sees them.

### <font color='purple'>Quiz 1</font>

**Question:** Which variable name is accepted by Python and follows the naming convention?

**Options:**
- A) `2nd_total`
- B) `cart total`
- C) `cart_total`
- D) `cart-total`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: a name cannot start with a digit.
- **B)** Wrong: a name cannot contain a space.
- **C)** Correct: it is lower case, joins words with `_` and says what it holds.
- **D)** Wrong: `-` means minus, so Python does not read this as one name.

---

## <font color='blue'>Topic 2: Know Each Value's Type and Change It</font> `25 min`

> <font color='purple'>**We can store a price. Why would `"250"` and `250` behave differently?**</font>

### <font color='green'>Example: four types in one order</font>

> <font color='purple'>**What kind of value is each detail of an order?**</font>

Every value has a **type**, which decides what we can do with it.

| Type | Holds | Examples |
|:--|:--|:--|
| `int` | whole number | `2`, `199`, `-5` |
| `float` | number with a decimal point | `45.5`, `250.0` |
| `str` | text inside quotes (a "string") | `"Rice"`, `"250"` |
| `bool` | a yes or no value | `True`, `False` |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: int, float, str, bool. Read `<class 'int'>` aloud as "the type is int".

```python
item_count = 2
price_per_kg = 45.5
item_name = "Rice"
is_member = False
print(type(item_count))
print(type(price_per_kg))
print(type(item_name))
print(type(is_member))
```

**Output**

```
<class 'int'>
<class 'float'>
<class 'str'>
<class 'bool'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 4** Store four details of an order, one of each type.
- **Lines 5 to 8** `type` finds the type of a value, and `print` shows it.

> <font color='green'>**Result**</font> The item count is an `int`, the price per kg is a `float`, the item name is a `str` and the membership flag is a `bool`.

### <font color='green'>Extending it: quick check on look-alikes</font>

> <font color='purple'>**What are the types of `250`, `250.0`, `"250"`, `True` and `"True"`?**</font>

Give learners 30 seconds to respond in chat.

#### <font color='#c2410c'>Logic Explanation</font>

- `250` is an `int`: no decimal point and no quotes.
- `250.0` is a `float`: the decimal point decides, even when nothing follows but zero.
- `"250"` is a `str`: quotes make it text.
- `True` is a `bool`. It needs a capital T and no quotes.
- `"True"` is a `str`, because of the quotes.

> <font color='green'>**Result**</font> Look for quotes first, then for a decimal point. How a value looks on screen is not enough to know its type.

### <font color='green'>Example: the bill that went wrong</font>

> <font color='purple'>**The order form sent the prices as text. What does `+` do with them?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Take guesses but keep the opening poll answer open until the Closing. Then run the cell.

```python
rice_text = "250"
oil_text = "199"
print(rice_text + oil_text)
print(rice_text * 3)
```

**Output**

```
250199
250250250
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** The quotes make both prices `str` values.
- **Line 3** With two strings, `+` joins them end to end.
- **Line 4** With a string and a whole number, `*` repeats the string.

> <font color='green'>**Result**</font> No error appears, yet the answer is wrong for a bill: the text `250199` instead of a sum. Silent mistakes like this reach the customer.

<p align="center"><img src="images/01_text_vs_number.png" alt="Horizontal bars for order G1001: joining the text prices shows Rs 2,50,199, while adding the numbers shows Rs 449" width="900"></p>

### <font color='green'>Extending it: text to whole number</font>

> <font color='purple'>**How do we turn the text into numbers we can add?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 449, then `str` and `int`. Conversion creates a new value; `rice_text` stays text.

```python
rice_price = int(rice_text)
oil_price = int(oil_text)
print(rice_price + oil_price)
print(type(rice_text), type(rice_price))
```

**Output**

```
449
<class 'str'> <class 'int'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** `int` reads the text and makes a whole number, stored under a new name.
- **Line 3** `+` now adds, because both values are numbers.
- **Line 4** Shows the type before and after.

> <font color='green'>**Result**</font> After `int`, the cart total is 449. Convert text from a form before calculating with it.

### <font color='green'>Extending it: decimals, and between int and float</font>

> <font color='purple'>**A price per kg arrives as `"45.50"`. Which conversion works?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 45.5, 449.0, then 45. Common guess: `int(45.9)` gives 46.

```python
price_per_kg = float("45.50")
print(price_per_kg)
print(float(449))
print(int(45.9))
```

**Output**

```
45.5
449.0
45
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** `float` turns the text into a decimal number. The last zero is not shown.
- **Line 3** `float` turns the whole number 449 into 449.0.
- **Line 4** `int` drops the decimal part of a float. It does not round to the nearest number.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. The same happens with `int("Rs 250")`, because the text is not a plain whole number.

```python
print(int("45.50"))
```

**Output** (last line of the error)

```
ValueError: invalid literal for int() with base 10: '45.50'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `int` accepts text only when it is written as a whole number. For decimal text, use `float` first.

> <font color='green'>**Result**</font> Use `float` for decimal text. `int(float("45.50"))` gives 45, but it throws away the 50 paise, so do that only when the rule allows it.

### <font color='green'>Extending it: number to text</font>

> <font color='purple'>**How do we put a number inside a message for the customer?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Pay Rs 449`, then `45.5 per kg`. Without `str`, Python raises a `TypeError`.

```python
print("Pay Rs " + str(449))
print(str(price_per_kg) + " per kg")
```

**Output**

```
Pay Rs 449
45.5 per kg
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `str` turns the integer 449 into text, so `+` can join the two strings.
- **Line 2** `str` does the same for the float.

> <font color='#b45309'>**Common mistake**</font> `"Pay Rs " + 449` fails with `TypeError: can only concatenate str (not "int") to str`. Wrap the number in `str`.

> <font color='green'>**Result**</font> `int`, `float` and `str` move a value between whole number, decimal number and text.

### <font color='purple'>Quiz 2</font>

**Question:** What does `print(int("250") + float("199"))` show?

**Options:**
- A) `250199.0`
- B) `449.0`
- C) `449`
- D) A `TypeError`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: both texts are converted to numbers, so nothing is joined.
- **B)** Correct: 250 (`int`) plus 199.0 (`float`) is the float 449.0.
- **C)** Wrong: when an `int` is added to a `float`, the answer is a `float`, so it shows `.0`.
- **D)** Wrong: Python can add an `int` and a `float`.

---

## <font color='blue'>Topic 3: Calculate and Compare</font> `27 min`

> <font color='purple'>**The prices are now numbers. How do we build the bill, pack the items and check the fee rule's limits?**</font>

| Operator | Meaning | Example | Answer |
|:-:|:--|:--|:-:|
| `+` | add | `7 + 2` | `9` |
| `-` | subtract | `7 - 2` | `5` |
| `*` | multiply | `7 * 2` | `14` |
| `/` | divide, always gives a float | `7 / 2` | `3.5` |
| `//` | integer division: divide and round down | `7 // 2` | `3` |
| `%` | modulo: the remainder | `7 % 2` | `1` |

### <font color='green'>Example: a bill and an average</font>

> <font color='purple'>**A shopper buys 3 kg of rice at Rs 45.50 per kg and oil for Rs 199, and pays with Rs 500. What is the change? Order G1002 has 20 items worth Rs 465: what is the average per item?**</font>

$$\boxed{\text{change} = \text{amount paid} - (\text{quantity} \times \text{price} + \text{other items})}$$

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 136.5, 335.5, 164.5, then 23.25. Ask learners to work out the first value by hand. Delivery fee is left out here.

```python
rice_total = 3 * 45.5
bill = rice_total + 199
change = 500 - bill
average_item_price = 465 / 20
print(rice_total, bill, change)
print(average_item_price)
```

**Output**

```
136.5 335.5 164.5
23.25
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Multiplies quantity by price.
- **Line 2** Adds the oil.
- **Line 3** Subtracts the bill from the money paid.
- **Line 4** Divides the cart value by the number of items.
- **Lines 5 and 6** Show the answers.

> <font color='green'>**Result**</font> The change is Rs 164.50, and an item in order G1002 costs Rs 23.25 on average.

### <font color='green'>Extending it: packing bags with // and %</font>

> <font color='purple'>**One bag holds 8 items. How many bags does order G1002 fill, and how many items are left?**</font>

$$20 = 8 \times 2 + 4 \quad\Rightarrow\quad 20 \mathbin{//} 8 = 2, \qquad 20 \bmod 8 = 4$$

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 2 and 4. Common guess: 2.5 bags, which is what `/` gives.

```python
item_count = 20
full_bags = item_count // 8
items_left = item_count % 8
print("Full bags:", full_bags)
print("Items left over:", items_left)
```

**Output**

```
Full bags: 2
Items left over: 4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores the number of items.
- **Line 2** `//` counts how many complete groups of 8 fit.
- **Line 3** `%` gives what remains after those groups.
- **Lines 4 and 5** Show both answers.

<p align="center"><img src="images/02_items_into_bags.png" alt="Twenty items drawn as two full bags of 8 and 4 left over, with 20 // 8 = 2 and 20 % 8 = 4" width="900"></p>

> <font color='green'>**Result**</font> The order fills 2 bags and has 4 items left over, so packing all of them takes a third bag.

### <font color='green'>Extending it: reward points and order of operations</font>

> <font color='purple'>**Suppose a shopper earns 1 point for every full Rs 100. How many points does Rs 465 earn, and how much more is needed for the next one?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `4 35`, then `648 898`. Ask which part of `250 + 199 * 2` Python works out first.

```python
cart_total = 465
points = cart_total // 100
short_by = 100 - cart_total % 100
print(points, short_by)
print(250 + 199 * 2, (250 + 199) * 2)
```

**Output**

```
4 35
648 898
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores the cart total of order G1002.
- **Line 2** Counts the full hundreds in 465.
- **Line 3** `%` runs before `-`: the remainder is 65, and $100 - 65 = 35$.
- **Line 4** Shows the points and the amount still needed.
- **Line 5** `*` runs before `+`. Brackets change the order.

> <font color='green'>**Result**</font> Rs 465 earns 4 points and needs Rs 35 more for the fifth. Use brackets when you want a sum done first.

### <font color='green'>Example: comparing the cart with a limit</font>

> <font color='purple'>**Is a Rs 465 cart big enough for free delivery at Rs 500?**</font>

A **comparison** gives a `bool`: `True` or `False`.

| Operator | Question it asks |
|:-:|:--|
| `==` | equal to? |
| `!=` | not equal to? |
| `>` and `<` | greater than? less than? |
| `>=` and `<=` | greater than or equal to? less than or equal to? |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: False, True, False, then `True False`. The last line shows why "500 or more" needs `>=`.

```python
print(cart_total >= 500)
print(cart_total == 465)
print(cart_total != 465)
print(500 >= 500, 500 > 500)
```

**Output**

```
False
True
False
True False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** 465 is below 500.
- **Lines 2 and 3** Test whether the value is equal, then not equal.
- **Line 4** At exactly 500, `>=` is true and `>` is false.

> <font color='green'>**Result**</font> The cart is below Rs 500. One `=` stores a value; two `==` ask whether values are equal.

### <font color='green'>Extending it: joining conditions with and, or, not</font>

> <font color='purple'>**Order G1002 belongs to a member. Does it get free delivery?**</font>

| Operator | Result is `True` when |
|:-:|:--|
| `A and B` | both are true |
| `A or B` | at least one is true |
| `not A` | A is false |

$$\boxed{\text{free} = (\text{cart} \ge 500) \ \text{or} \ (\text{member and cart} \ge 300)}$$

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `False True True`, then `False`.

```python
is_member = True
big_cart = cart_total >= 500
member_cart = is_member and cart_total >= 300
free_delivery = big_cart or member_cart
print(big_cart, member_cart, free_delivery)
print(not is_member)
```

**Output**

```
False True True
False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Marks the shopper as a member.
- **Line 2** Tests the Rs 500 limit.
- **Line 3** Needs both: a member and at least Rs 300.
- **Line 4** Needs at least one of the two routes.
- **Line 5** Shows the three `bool` values.
- **Line 6** `not` flips `True` to `False`.

> <font color='green'>**Result**</font> Order G1002 gets free delivery through the member route. When you write `and` and `or` on one line, Python does `and` first, so add brackets to show your meaning.

### <font color='green'>Extending it: comparing text with a number</font>

> <font color='purple'>**What if the cart total is still text?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Unlike joining two texts, this mistake is not silent.

```python
print("250199" >= 500)
```

**Output** (last line of the error)

```
TypeError: '>=' not supported between instances of 'str' and 'int'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Python cannot decide whether a text is larger than a number.

> <font color='green'>**Result**</font> Convert first, then compare.

### <font color='purple'>Quiz 3</font>

**Question:** An order has 29 items and one bag holds 8. What are `29 // 8` and `29 % 8`?

**Options:**
- A) `3.625` and `5`
- B) `4` and `5`
- C) `5` and `3`
- D) `3` and `5`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: `3.625` is the answer of `29 / 8`, not of `//`.
- **B)** Wrong: `//` rounds down, so it does not move up to 4.
- **C)** Wrong: the two answers are swapped.
- **D)** Correct: $29 = 8 \times 3 + 5$, so there are 3 full bags and 5 items left.

---

## <font color='blue'>Topic 4: Let the Code Decide the Fee</font> `25 min`

> <font color='purple'>**A condition answers `True` or `False`. How do we make the notebook charge a different fee for each answer?**</font>

An **if** statement runs some lines only when a condition is true. The condition line ends with a colon `:`. The lines that belong to it are **indented** (moved right); Colab usually indents the next line for you.

### <font color='green'>Example: two choices with if and else</font>

> <font color='purple'>**Does order G1001, worth Rs 449, reach the Rs 500 limit?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Delivery fee applies`. Ask which line is skipped.

```python
cart_total = 449
if cart_total >= 500:
    print("Free delivery")
else:
    print("Delivery fee applies")
```

**Output**

```
Delivery fee applies
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores the cart total.
- **Lines 2 and 3** If the condition is true, run the indented line.
- **Lines 4 and 5** `else` covers every other case. It has no condition of its own.

> <font color='green'>**Result**</font> Exactly one of the two messages appears. This cell checks only the Rs 500 limit; the full rule has three outcomes.

### <font color='green'>Extending it: the full rule with elif</font>

> <font color='purple'>**What fee does order G1001 pay under the full rule? The shopper is not a member.**</font>

`elif` (short for "else if") adds another condition. Python checks from top to bottom, runs the **first** true branch and skips the rest.

```mermaid
flowchart TB
    A{"cart 500 or more,<br>or member and cart 300 or more?"} -->|True| B["Fee Rs 0"]
    A -->|False| C{"cart 200 or more?"}
    C -->|True| D["Fee Rs 25"]
    C -->|False| E["Fee Rs 50"]
```

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 25, from the `elif` branch.

```python
cart_total = 449
is_member = False
if cart_total >= 500 or (is_member and cart_total >= 300):
    delivery_fee = 0
elif cart_total >= 200:
    delivery_fee = 25
else:
    delivery_fee = 50
print("Delivery fee:", delivery_fee)
```

**Output**

```
Delivery fee: 25
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Store the two facts the rule needs.
- **Lines 3 and 4** Free delivery: a big cart, or a member with at least Rs 300.
- **Lines 5 and 6** Reached only if line 3 was false: Rs 200 or more pays 25.
- **Lines 7 and 8** Every remaining cart pays 50.
- **Line 9** Is not indented, so it runs whichever branch was chosen.

> <font color='green'>**Result**</font> Order G1001 pays Rs 25: it is below Rs 500, the shopper is not a member, and the cart is at least Rs 200.

### <font color='green'>Extending it: test the limits</font>

> <font color='purple'>**Does the rule behave correctly exactly at a limit, and just below it?**</font>

Change the first two lines of the cell and run it again for each row.

| `cart_total` | `is_member` | Branch that runs | Fee |
|:-:|:-:|:--|:-:|
| `500` | `False` | `if` | 0 |
| `499` | `False` | `elif` | 25 |
| `300` | `True` | `if` | 0 |
| `299` | `True` | `elif` | 25 |
| `200` | `False` | `elif` | 25 |
| `199` | `True` | `else` | 50 |

> <font color="red">**🎯 Instructor Note**</font> Let learners predict each row before running it. Common mistake: expecting free delivery for every member.

#### <font color='#c2410c'>Logic Explanation</font>

- "Rs 500 or more" includes 500, so the rule uses `>=`. With `>`, a cart of exactly 500 from a non-member would wrongly pay Rs 25.
- Membership alone is not enough: line 3 also needs the cart to be at least Rs 300.

<p align="center"><img src="images/03_cart_totals.png" alt="Histogram of the cart totals of 120 invented orders with dashed lines at Rs 200, Rs 300 for members, and Rs 500" width="900"></p>

> <font color='green'>**Result**</font> Test each limit and the value just below it. The chart shows that the 120 invented orders fall on both sides of every limit.

### <font color='green'>Extending it: the order of conditions</font>

> <font color='purple'>**What if the Rs 200 test is written first? A cart is Rs 600.**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 25, although the rule promises free delivery.

```python
cart_total = 600
if cart_total >= 200:
    delivery_fee = 25
elif cart_total >= 500 or (is_member and cart_total >= 300):
    delivery_fee = 0
else:
    delivery_fee = 50
print("Delivery fee:", delivery_fee)
```

**Output**

```
Delivery fee: 25
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 2 and 3** 600 is at least 200, so this branch runs first.
- **Lines 4 and 5** Never reached for any cart that should be free, because such a cart is also at least 200.
- **Line 8** Shows the wrong fee. `is_member` still holds the value from the earlier cell.

<p align="center"><img src="images/04_fee_outcomes.png" alt="Grouped bars for 120 orders. Correct order: 67 free, 34 pay Rs 25, 19 pay Rs 50. Rs 200 test first: 0 free, 101 pay Rs 25, 19 pay Rs 50" width="900"></p>

> <font color='green'>**Result**</font> No error appears, but the fee is wrong. Applied to all 120 orders (chart), the wrong order gives free delivery to none instead of 67. Write the most specific rule first.

### <font color='green'>Extending it: a missing indent</font>

> <font color='purple'>**What happens if the line under `if` is not indented?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error before anything runs. Fix it by indenting line 2.

```python
if cart_total >= 500:
print("Free delivery")
```

**Output** (last line of the error)

```
IndentationError: expected an indented block after 'if' statement on line 1
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Starts at the left edge, so Python finds nothing that belongs to the `if`.

> <font color='green'>**Result**</font> Indentation is part of Python: it shows which lines belong to a branch.

### <font color='purple'>Quiz 4</font>

**Question:** Using the correct fee rule, what is `delivery_fee` when `cart_total = 300` and `is_member = True`?

**Options:**
- A) `0`
- B) `25`
- C) `50`
- D) Both `0` and `25`, one after the other

**Correct Answer:** A

**Explanation:**
- **A)** Correct: the shopper is a member and $300 \ge 300$, so the first branch runs.
- **B)** Wrong: the cart is at least 200, but the `elif` is skipped because the first branch already ran.
- **C)** Wrong: `else` runs only when both conditions above it are false.
- **D)** Wrong: only one branch of an `if`, `elif`, `else` chain runs.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: the checkout showed Rs 2,50,199 for rice and oil. We now fix it, using each topic once.

> <font color='purple'>**1. Where does the work go, and how are values kept?**</font>

In a Colab notebook: a text cell says which order this is, and a code cell stores values in clear names such as `cart_total` (Topic 1).

> <font color='purple'>**2. Why was the bill wrong?**</font>

The prices were `str` values, so `+` joined them. `int` turns them into numbers (Topic 2).

> <font color='purple'>**3. What are the correct total, fee, payment and points?**</font>

```python
cart_total = int("250") + int("199")
is_member = False
if cart_total >= 500 or (is_member and cart_total >= 300):
    delivery_fee = 0
elif cart_total >= 200:
    delivery_fee = 25
else:
    delivery_fee = 50
print("Cart:", cart_total, "Fee:", delivery_fee)
print("Pay:", cart_total + delivery_fee, "Points:", cart_total // 100)
```

**Output**

```
Cart: 449 Fee: 25
Pay: 474 Points: 4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Converts both text prices, then adds them (Topics 2 and 3).
- **Line 2** Stores the membership as a `bool` (Topics 1 and 2).
- **Lines 3 to 8** Compare and choose one fee (Topics 3 and 4).
- **Line 9** Shows the cart total and the fee.
- **Line 10** Adds the fee, and counts the full hundreds in the cart (Topic 3).

<p align="center"><img src="images/05_closing_bill.png" alt="Bill for order G1001: cart total Rs 449 plus delivery fee Rs 25 gives Rs 474 to pay" width="900"></p>

Finish with **Runtime > Restart session and run all** to confirm that the notebook works from top to bottom (Topic 1).

### <font color='green'>Outcome</font>

| Order G1001 | Prices left as text | Prices converted to numbers |
|:--|:-:|:-:|
| Cart total | `"250199"` | `449` |
| Comparing the total with 500 | `TypeError` | `False` |
| Delivery fee | not decided | Rs 25 |
| Amount to pay | not calculated | Rs 474 |

> <font color='green'>**Therefore,**</font> the checkout notebook must convert text to numbers, calculate the total, and then test the fee conditions from the most specific to the most general. Order G1001 pays Rs 474. Conversion stops with an error if a price arrives as text such as `"Rs 250"`, so the form must send plain numbers.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: `"250" + "199"` gives `250199`, with no error. Compare it with learners' votes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Notebook cells | Code cells run Python; text cells hold Markdown notes; check with Restart session and run all |
| Variables and naming | `=` stores a value; use clear lower-case names with `_`; names are case-sensitive and cannot start with a digit |
| Data types | `int` whole number, `float` decimal number, `str` text, `bool` `True` or `False` |
| Type conversion | `int`, `float` and `str` convert values; `int` drops a float's decimal part and rejects `"45.50"` |
| Arithmetic operators | `/` gives a float, `//` rounds the quotient down, `%` gives the remainder |
| Boolean expressions | Comparisons and `and`, `or`, `not` give `True` or `False` |
| if/elif/else | The first true branch runs; order the conditions with care and indent each branch |
| **Practical value** | You can turn a written rule, such as a fee, a discount or a pass mark, into code that you can test |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
