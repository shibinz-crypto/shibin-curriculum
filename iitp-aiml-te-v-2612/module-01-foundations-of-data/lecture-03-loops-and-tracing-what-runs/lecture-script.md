# <font color='#1d4ed8'>Lecture Script: Loops and Tracing What Runs</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Go through the orders with a for loop | Write a for loop that iterates over a sequence | 27 |
| 2 | Repeat until a stop rule is met | Write a while loop that terminates on a stated condition | 25 |
| 3 | Skip, stop and choose | Apply break and continue to exit or skip iterations in a loop<br>Predict which branch of a conditional executes for a given input | 28 |
| 4 | Trace the loop and find the endless one | Trace the value of a variable through successive loop iterations<br>Identify the condition in a loop that prevents it from terminating | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep the string loop and the countdown quick, and spend the time on `range`, the while stop rule and the difference between `break` and `continue`.
> In Topic 4 fill the trace tables on screen with learners. Never run a loop that cannot stop; every such cell is marked and is only read, not run.

---

## <font color='blue'>Scenario</font>

An analyst at a Zomato-style food ordering app prepares the Friday dinner-rush report for one restaurant. The orders arrive numbered 1, 2, 3 and so on.

| What the report must handle | The rule |
|:--|:--|
| Order amount | Between Rs 101 and Rs 349, worked out from the order number |
| Cancelled orders | Every 7th order is cancelled, so the kitchen does not cook it |
| Kitchen limit | The kitchen accepts 30 orders, then closes the queue |
| Gift on an order | Rs 300 or more gets a free dessert, Rs 200 or more a free drink, otherwise no gift |

> <font color="red">**🎯 Instructor Note**</font> Zomato is only the setting; do not claim it uses these rules or numbers. The 120 orders in `data/dinner_rush_orders.csv` are invented for teaching.
> Learners do not open the file; the notebook works each amount out from the order number. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

The analyst wrote a nightly job: "keep taking orders until 30 are accepted". She forgot the one line that adds 1 to the count of accepted orders. She ran the cell, and it kept running. After an hour the notebook was still busy, and the restaurant manager never received the Friday rush numbers.

> <font color='purple'>**How do we write loops that go through the orders, skip the cancelled ones, stop at the right moment, and can be checked one pass at a time?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The loop says `while accepted < 30:` and nothing inside it changes `accepted`. How many times does it run: 30 times, 0 times or it never stops?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep working in **Google Colab**, in a new notebook. Everything below uses only what you already know, plus the loop words listed here.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `for`, `in`, `range` | repeat lines once for each value in a sequence |
| 2 | `while` | repeat lines for as long as a condition is true |
| 3 | `break`, `continue`, `if`, `elif`, `else` | stop a loop, skip one pass, choose one branch |
| 4 | `print` inside a loop, trace table, the stop button | follow a variable pass by pass, and stop a cell that will not end |

---

## <font color='blue'>How: Walking Through the Dinner Rush</font>

```mermaid
flowchart LR
    A["Topic 1<br>for loop"] --> B["Topic 2<br>while loop"]
    B --> C["Topic 3<br>break, continue, branches"]
    C --> D["Topic 4<br>Trace and endless loops"]
    D --> E["Closing<br>Report that finishes"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Go Through the Orders with a for Loop</font> `27 min`

> <font color='purple'>**Last session you handled one order at a time. How do we handle order 1, 2, 3 and on without copying the same lines again and again?**</font>

Last session you stored values in variables, calculated with `+ - * / // %`, compared values and chose a branch with `if`, `elif` and `else`. All of that worked on a single value. Tonight there are many orders, so we need the computer to repeat lines for us.

A **loop** repeats some lines. A **for loop** repeats them once for each value in a **sequence** (values that come one after another). `range(1, 6)` is a sequence of whole numbers that starts at 1 and stops before 6.

### <font color='green'>Example: the first for loop</font>

> <font color='purple'>**How do we show order numbers 1 to 5, one line each?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: five lines, Order number 1 to Order number 5. Common guess: the loop also shows 6.

```python
for order in range(1, 6):
    print("Order number", order)
```

**Output**

```
Order number 1
Order number 2
Order number 3
Order number 4
Order number 5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `for order in range(1, 6):` means: take each number in the sequence, one at a time, store it in `order` and run the indented lines. The colon at the end is required.
- **Line 2** The indented line is the **loop body**. It runs once for each value, so `print` runs five times.
- `range(1, 6)` includes 1 and leaves out 6. The number after the comma is where the sequence stops, and it is not part of it.

> <font color='green'>**Result**</font> The loop ran five times, and `order` held a new value on each pass.

<p align="center"><img src="images/01_range_values.png" alt="Three number lines showing the values produced by range(1, 6), range(4) and range(0, 10, 3)" width="900"></p>

### <font color='green'>Extending it: other ways to write range</font>

> <font color='purple'>**What if we give range only one number, or add a third number?**</font>

| Written as | Starts at | Stops before | Step | Values |
|:--|:-:|:-:|:-:|:--|
| `range(1, 6)` | 1 | 6 | 1 | 1, 2, 3, 4, 5 |
| `range(4)` | 0 | 4 | 1 | 0, 1, 2, 3 |
| `range(0, 10, 3)` | 0 | 10 | 3 | 0, 3, 6, 9 |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 0, 1, 2, 3 and then 0, 3, 6, 9. Common guess: the first loop starts at 1.

```python
print("range(4):")
for n in range(4):
    print(n)
print("range(0, 10, 3):")
for n in range(0, 10, 3):
    print(n)
```

**Output**

```
range(4):
0
1
2
3
range(0, 10, 3):
0
3
6
9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 3** With one number, `range` starts at 0 and stops before that number. The loop runs 4 times.
- **Lines 4 to 6** The third number is the step: each value is 3 more than the one before.

> <font color='green'>**Result**</font> `range(4)` gives four values, starting at 0. The step lets us skip numbers.

> <font color='#b45309'>**Common mistake**</font> Writing `range(1, 5)` when we want orders 1 to 5. It stops before 5, so order 5 is missed. Use `range(1, 6)`.

### <font color='green'>Extending it: looping over the letters of a string</font>

> <font color='purple'>**A text value is also a sequence. What does a for loop do with a dish code?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: seven lines, one letter each, with I shown twice. Ask how many times the body ran.

```python
for letter in "BIRYANI":
    print(letter)
```

**Output**

```
B
I
R
Y
A
N
I
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The sequence is the text `"BIRYANI"`. The loop takes one character at a time, from left to right, and stores it in `letter`.
- **Line 2** Prints the character. There is one pass for each character, so 7 passes.

> <font color='green'>**Result**</font> A for loop can go over a range of numbers or over the characters of a string. The loop variable (`order`, `n`, `letter`) takes one value per pass.

### <font color='green'>Extending it: adding up the first five orders</font>

> <font color='purple'>**What is the total value of orders 1 to 5?**</font>

The notebook works out each amount from the order number with `amount = 100 + (order * 37) % 251`. This is a rule invented for teaching. `%` runs before `+`, so Python first finds the remainder and then adds 100.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: five lines, with the total growing to 1055. Ask which line makes the total grow.

```python
total = 0
for order in range(1, 6):
    amount = 100 + (order * 37) % 251
    total = total + amount
    print("Order", order, "amount", amount, "total", total)
```

**Output**

```
Order 1 amount 137 total 137
Order 2 amount 174 total 311
Order 3 amount 211 total 522
Order 4 amount 248 total 770
Order 5 amount 285 total 1055
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Starts the total at 0, before the loop. It is outside the loop so that it is set only once.
- **Line 3** Works out this order's amount from the order number.
- **Line 4** Adds the amount to the total and stores the answer back in `total`.
- **Line 5** Shows the running total after each order.

> <font color='green'>**Result**</font> The first five orders add up to Rs 1055. The loop did the same three lines five times, with a new `order` each time.

### <font color='purple'>Quiz 1</font>

**Question:** How many values does `range(3, 8)` give, and what is the last one?

**Options:**
- A) 6 values, the last is 8
- B) 5 values, the last is 7
- C) 5 values, the last is 8
- D) 8 values, the last is 7

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the sequence stops before 8, so 8 is never included, and there are not 6 values.
- **B)** Correct: the values are 3, 4, 5, 6 and 7, which is 5 values.
- **C)** Wrong: the count of 5 is right, but 8 is left out.
- **D)** Wrong: this counts from 1 to 8, but the sequence starts at 3, so it does not give 8 values.

---

## <font color='blue'>Topic 2: Repeat Until a Stop Rule Is Met</font> `25 min`

> <font color='purple'>**The for loop needs the values up front. What if the report must keep taking orders until the total reaches Rs 1,000, and we do not know how many that takes?**</font>

A **while loop** repeats its body for as long as a condition is true. Python checks the condition before every pass, including the first. The body must change something that the condition looks at, or the condition never becomes false.

### <font color='green'>Example: take orders until the total reaches Rs 1,000</font>

> <font color='purple'>**How many orders does the kitchen take before the total is Rs 1,000 or more?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 5 orders and a total of 1055. The total jumps past 1000, so it does not stop on exactly 1000.

```python
total = 0
order = 0
while total < 1000:
    order = order + 1
    total = total + 100 + (order * 37) % 251
print("Orders taken:", order)
print("Total:", total)
```

**Output**

```
Orders taken: 5
Total: 1055
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Start the total and the order count at 0, before the loop.
- **Line 3** The stop rule: keep going while `total < 1000`. Python checks it before each pass.
- **Line 4** Moves to the next order number.
- **Line 5** Adds this order's amount. This is the line that moves `total` towards 1000.
- **Lines 6 and 7** Not indented, so they run once, after the loop has ended.

> <font color='green'>**Result**</font> The loop stopped after 5 orders with a total of 1055, because the check `1055 < 1000` is False.

<p align="center"><img src="images/02_total_until_1000.png" alt="Bar chart of the running total after each of orders 1 to 5, crossing the Rs 1000 line at order 5" width="900"></p>

### <font color='green'>Extending it: a countdown for the food to be ready</font>

> <font color='purple'>**Can a while loop count down instead of up?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 3, 2, 1 and then the message. Common guess: it also shows 0.

```python
minutes = 3
while minutes > 0:
    print("Ready in", minutes, "min")
    minutes = minutes - 1
print("Food is ready")
```

**Output**

```
Ready in 3 min
Ready in 2 min
Ready in 1 min
Food is ready
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** The stop rule: keep going while `minutes` is above 0.
- **Line 4** Takes 1 off each pass, so `minutes` moves towards 0 and the rule eventually fails.
- **Line 5** Runs after the loop. When `minutes` reached 0, the check `0 > 0` was False and the body did not run again.

> <font color='green'>**Result**</font> The loop ran 3 times. The variable in the condition moved in the direction that makes the condition false.

### <font color='green'>Extending it: a condition that is false at the start</font>

> <font color='purple'>**What if the total is already above 1,000 before the loop begins?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: only Done. The body never runs. A while loop can run zero times; ask how that differs from the examples before.

```python
total = 1200
while total < 1000:
    print("Taking an order")
print("Done")
```

**Output**

```
Done
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `1200 < 1000` is False on the first check, so Python skips the body completely.
- **Line 4** Runs straight away.

> <font color='green'>**Result**</font> Because the condition is checked first, a while loop may run 0 times.

### <font color='green'>Extending it: two stop rules joined with and</font>

> <font color='purple'>**What if the kitchen also closes after 3 orders, even when the total is below Rs 1,000?**</font>

The loop continues only while **both** parts are true, so it ends as soon as either part becomes False.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 3 orders and 522. The total is still below 1000, so the order limit is what stops the loop.

```python
total = 0
order = 0
while total < 1000 and order < 3:
    order = order + 1
    total = total + 100 + (order * 37) % 251
print("Orders:", order, "Total:", total)
```

**Output**

```
Orders: 3 Total: 522
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `and` needs both checks to be True. After order 3, `order < 3` is False, so the loop ends, with the total at 522 (137 + 174 + 211).

> <font color='green'>**Result**</font> Joining conditions with `and` gives a loop two ways to end, and the first one reached wins.

### <font color='purple'>Quiz 2</font>

**Question:** What does this code print, and how many times did the loop body run?

```python
n = 10
while n > 4:
    n = n - 3
print(n)
```

**Options:**
- A) 7, one pass
- B) 4, three passes
- C) 1, three passes
- D) 4, two passes

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: 7 is the value after the first pass, but `7 > 4` is True, so the loop runs again.
- **B)** Wrong: the value 4 is right, but there are only two passes (10 to 7, then 7 to 4).
- **C)** Wrong: at 4 the check `4 > 4` is False, so the loop does not go on to reach 1.
- **D)** Correct: n goes 10, 7, 4; the body ran twice, and at 4 the condition fails.

---

## <font color='blue'>Topic 3: Skip, Stop and Choose</font> `28 min`

> <font color='purple'>**So far every loop ran its whole body on each pass and ended only at the loop line. Every 7th order is cancelled, and the manager only wants the first very large order. How do we skip one pass, or end the loop early, without changing the loop line?**</font>

Two words change what a loop does from inside its body. **`continue`** skips the rest of the current pass and goes to the next value. **`break`** ends the whole loop at once.

### <font color='green'>Example: skip the cancelled orders with continue</font>

> <font color='purple'>**Which orders from 5 to 9 does the kitchen cook, when every 7th order is cancelled?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: orders 5, 6, 8 and 9. Order 7 is skipped because 7 % 7 is 0.

```python
for order in range(5, 10):
    if order % 7 == 0:
        continue
    print("Cook order", order)
```

**Output**

```
Cook order 5
Cook order 6
Cook order 8
Cook order 9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** A multiple of 7 has remainder 0 when divided by 7, so this is True only for order 7.
- **Line 3** `continue` jumps back to the top of the loop for order 8. The `print` on line 4 is not reached for order 7.
- **Line 4** Runs for every other order.

> <font color='green'>**Result**</font> Order 7 is skipped and the loop carries on with the next value.

### <font color='green'>Extending it: stop at the first big order with break</font>

> <font color='purple'>**Which is the first order of Rs 340 or more, and do we need to look at all 120?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: order 27 at Rs 346, then Loop ended. Orders 28 to 120 are never checked.

```python
for order in range(1, 121):
    amount = 100 + (order * 37) % 251
    if amount >= 340:
        print("First big order:", order, "Rs", amount)
        break
print("Loop ended")
```

**Output**

```
First big order: 27 Rs 346
Loop ended
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The loop is allowed to run over all 120 orders.
- **Line 3** Checks whether this amount is Rs 340 or more.
- **Line 5** `break` ends the loop right away, even though 93 orders are left.
- **Line 6** Not indented, so it runs once after the loop, whether it ended by `break` or by finishing the range.

> <font color='green'>**Result**</font> `break` ended the loop at order 27. A for loop does not always run to the end of its sequence.

<p align="center"><img src="images/03_skip_and_stop.png" alt="Bar chart of order amounts for orders 1 to 27 with orders 7, 14 and 21 greyed out as cancelled and order 27 marked as the first big order" width="900"></p>

### <font color='green'>Extending it: break in place of continue</font>

> <font color='purple'>**What if we use `break` where we meant `continue`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: only orders 5 and 6. Common guess: the same four orders as before.

```python
for order in range(5, 10):
    if order % 7 == 0:
        break
    print("Cook order", order)
```

**Output**

```
Cook order 5
Cook order 6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** At order 7, `break` ends the whole loop, so orders 8 and 9 are never reached.

> <font color='green'>**Result**</font> `continue` skips one pass, while `break` ends the loop. One word decides whether orders 8 and 9 are cooked.

> <font color='#b45309'>**Common mistake**</font> Using `break` to skip one value. Ask: should the loop go on afterwards? If yes, use `continue`.

### <font color='green'>Example: predict which branch runs</font>

> <font color='purple'>**Which gift does each order get: a dessert for Rs 300 or more, a drink for Rs 200 or more, otherwise nothing?**</font>

Inside a loop, an `if`, `elif`, `else` chain is checked once on each pass, and Python runs the first branch whose condition is True. Before you run the code, find the branch for each amount.

| Order | Amount (Rs) | Your prediction |
|:-:|:-:|:--|
| 5 | 285 | ? |
| 6 | 322 | ? |
| 7 | 108 | ? |
| 8 | 145 | ? |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 285 is a drink (below 300, so the first check fails and the second passes), 322 a dessert, 108 and 145 no gift.

```python
for order in range(5, 9):
    amount = 100 + (order * 37) % 251
    if amount >= 300:
        print(order, amount, "Free dessert")
    elif amount >= 200:
        print(order, amount, "Free drink")
    else:
        print(order, amount, "No gift")
```

**Output**

```
5 285 Free drink
6 322 Free dessert
7 108 No gift
8 145 No gift
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** True only when the amount is 300 or more. For 285 it is False, so Python moves to the next check.
- **Line 5** Reached only when the first check failed. For 285 it is True, so the drink branch runs and the `else` is skipped.
- **Line 7** Reached only when both checks failed.

> <font color='green'>**Result**</font> Exactly one branch ran for each order. To predict it, check the conditions from the top and stop at the first True one.

### <font color='green'>Extending it: the boundary, and the order of the conditions</font>

> <font color='purple'>**Which branch runs for an amount of exactly Rs 300? And what if we swap the first two conditions?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 298 and 299 get a drink; 300 and 301 get a dessert, because `>=` includes 300. Common guess: 300 gets a drink.

```python
for amount in range(298, 302):
    if amount >= 300:
        print(amount, "Free dessert")
    elif amount >= 200:
        print(amount, "Free drink")
```

**Output**

```
298 Free drink
299 Free drink
300 Free dessert
301 Free dessert
```

Now swap the first two conditions and test a single amount of 322.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: Free drink. A 322 order is 200 or more, so the first check is True and the dessert check is never reached.

```python
amount = 322
if amount >= 200:
    print("Free drink")
elif amount >= 300:
    print("Free dessert")
```

**Output**

```
Free drink
```

#### <font color='#c2410c'>Code Explanation</font>

- **First cell** `>=` includes the boundary value, so 300 takes the first branch.
- **Second cell** With the checks swapped, a bigger amount is caught by the wider check first. The dessert branch can never run.

> <font color='green'>**Result**</font> The conditions are checked from the top, and the first True one wins. Put the narrowest condition first.

### <font color='purple'>Quiz 3</font>

**Question:** What does this code print?

```python
for order in range(1, 6):
    if order == 3:
        continue
    print(order)
```

**Options:**
- A) 1, 2, 4, 5
- B) 1, 2
- C) 1, 2, 3, 4, 5
- D) 3

**Correct Answer:** A

**Explanation:**
- **A)** Correct: for order 3 the `continue` skips the `print`, and the loop goes on to 4 and 5.
- **B)** Wrong: this is what `break` would do, because `break` ends the loop at 3.
- **C)** Wrong: it ignores the `continue`, which stops 3 from being printed.
- **D)** Wrong: 3 is the one value that is skipped, not the only one printed.

---

## <font color='blue'>Topic 4: Trace the Loop and Find the Endless One</font> `25 min`

> <font color='purple'>**With `continue`, `break` and branches inside a loop, the output gets harder to guess. The Topic 2 loop gave 5 orders and Rs 1055. How can we prove it by following each variable, and how do we spot a loop that will never give an answer?**</font>

To **trace** a loop is to follow it pass by pass and write down the value of each variable. A trace shows what really happens, instead of what we expect. We can do it on paper with a table, or by putting a `print` inside the loop.

### <font color='green'>Example: trace the order loop</font>

> <font color='purple'>**What are `order`, `amount` and `total` at the end of each pass of the Topic 2 loop?**</font>

Fill in the table by hand first. The amounts come from `100 + (order * 37) % 251`.

| Pass | `order` | `amount` | `total` | Check at the top for the next pass: `total < 1000` |
|:-:|:-:|:-:|:-:|:--|
| 1 | 1 | ? | ? | ? |
| 2 | 2 | ? | ? | ? |
| 3 | 3 | ? | ? | ? |
| 4 | 4 | ? | ? | ? |
| 5 | 5 | ? | ? | ? |

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat for each row. Expected totals: 137, 311, 522, 770, 1055. Only the last check is False.

```python
total = 0
order = 0
while total < 1000:
    order = order + 1
    amount = 100 + (order * 37) % 251
    total = total + amount
    print(order, amount, total)
```

**Output**

```
1 137 137
2 174 311
3 211 522
4 248 770
5 285 1055
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** Each pass first moves `order` on by 1.
- **Line 5** Then works out the amount for that order.
- **Line 6** Then adds it to `total`.
- **Line 7** Shows the three values at the end of the pass. Each output row is one row of the trace table.

> <font color='green'>**Result**</font> The completed trace is below. The total stays under 1000 for four passes and becomes 1055 on pass 5, which is where the loop ends.

| Pass | `order` | `amount` | `total` | `total < 1000` |
|:-:|:-:|:-:|:-:|:--|
| 1 | 1 | 137 | 137 | True |
| 2 | 2 | 174 | 311 | True |
| 3 | 3 | 211 | 522 | True |
| 4 | 4 | 248 | 770 | True |
| 5 | 5 | 285 | 1055 | False |

### <font color='green'>Extending it: trace a counter that skips cancelled orders</font>

> <font color='purple'>**For orders 1 to 8, what is the value of `accepted` after each order, when order 7 is cancelled?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `accepted` rises 1 to 6, nothing is shown for order 7, then 8 shows 7. Common guess: order 8 shows 8.

```python
accepted = 0
for order in range(1, 9):
    if order % 7 == 0:
        continue
    accepted = accepted + 1
    print(order, accepted)
```

**Output**

```
1 1
2 2
3 3
4 4
5 5
6 6
8 7
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** For order 7 the condition is True, so `continue` skips lines 5 and 6. `accepted` keeps the value 6 and nothing is printed.
- **Line 5** For all other orders, adds 1 to the count.

> <font color='green'>**Result**</font> After order 8, `accepted` is 7, not 8. Order numbers and counts differ once a pass is skipped, and a trace shows it.

### <font color='green'>Example: the loop that never ends</font>

> <font color='purple'>**What is wrong with the nightly job from the Problem Statement?**</font>

An **infinite loop** is a loop whose condition never becomes False. Read the code below. **Do not run this cell.**

<font color="red">**Not to be run: this loop never stops.**</font>

```python
accepted = 0
order = 0
while accepted < 30:
    order = order + 1
```

> <font color="red">**🎯 Instructor Note**</font> Read this cell on screen; do not run it. If a learner runs it by mistake, the cell keeps running: click the stop button on the cell, or choose **Runtime > Interrupt execution** (check the menu label in live Colab).
> The condition looks at `accepted`, but only `order` changes inside the loop.

#### <font color='#c2410c'>Logic Explanation</font>

- **Line 3** The condition looks at `accepted`. It starts at 0, so `0 < 30` is True.
- **Line 4** The body changes `order`, not `accepted`. So `accepted` stays 0 after every pass, and the condition is True forever.

To prove it without risk, we run only four passes with a for loop and print the condition.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: four lines, each with `accepted: 0` and `condition: True`.

```python
accepted = 0
for turn in range(1, 5):
    print("Pass", turn, "accepted:", accepted, "condition:", accepted < 30)
```

**Output**

```
Pass 1 accepted: 0 condition: True
Pass 2 accepted: 0 condition: True
Pass 3 accepted: 0 condition: True
Pass 4 accepted: 0 condition: True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** This loop is safe because `range(1, 5)` has four values, so it ends by itself.
- **Line 3** Shows the variable the condition looks at, and the answer of the condition. It never becomes False.

> <font color='green'>**Result**</font> The trace shows that `accepted` never changes, so the condition `accepted < 30` never becomes False. This is the trace you do before a run, and it is how you find the fault.

<p align="center"><img src="images/04_accepted_flat_vs_rising.png" alt="Line chart over six passes: accepted stays at 0 in the broken loop and rises to 6 in the fixed loop" width="900"></p>

### <font color='green'>Extending it: fix the loop so that it ends</font>

> <font color='purple'>**Which one line makes the condition able to become False?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: Accepted: 30. The added line is the one that moves `accepted` towards 30.

```python
accepted = 0
order = 0
while accepted < 30:
    order = order + 1
    accepted = accepted + 1
print("Accepted:", accepted)
```

**Output**

```
Accepted: 30
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** Adds 1 to `accepted` on every pass, so it goes 1, 2, 3 and on to 30, where `30 < 30` is False.

> <font color='green'>**Result**</font> The loop now ends after 30 passes. When you read a while loop, find the variable in the condition, and check that the body changes it in the right direction.

### <font color='green'>Extending it: other ways a loop can fail to end</font>

> <font color='purple'>**What if the variable changes, but the wrong way?**</font>

| Cause | Example | Why it never ends |
|:--|:--|:--|
| The variable in the condition is never changed | `while accepted < 30:` with no change to `accepted` | the condition keeps its first answer |
| The variable moves the wrong way | `while minutes > 0:` with `minutes = minutes + 1` | `minutes` goes 4, 5, 6 and never reaches 0 |
| The condition is always True, with no `break` | `while True:` and nothing that ends it | nothing can make it False |

<font color="red">**Not to be run: this loop never stops.**</font>

```python
minutes = 3
while minutes > 0:
    minutes = minutes + 1
```

A safe check of four passes shows the direction.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 4, 5, 6, 7. Ask whether `minutes` is getting closer to 0 or further away.

```python
minutes = 3
for turn in range(1, 5):
    minutes = minutes + 1
    print("Pass", turn, "minutes:", minutes)
```

**Output**

```
Pass 1 minutes: 4
Pass 2 minutes: 5
Pass 3 minutes: 6
Pass 4 minutes: 7
```

A `while True:` loop is fine when a `break` ends it. This one stops at the first order of Rs 340 or more.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: order 27, the same order the for loop with `break` found in Topic 3.

```python
order = 0
while True:
    order = order + 1
    if 100 + (order * 37) % 251 >= 340:
        break
print("First big order:", order)
```

**Output**

```
First big order: 27
```

#### <font color='#c2410c'>Code Explanation</font>

- **Second block** `minutes` rises 4, 5, 6, 7 and moves away from 0, so `minutes > 0` stays True.
- **Third block** The condition `True` can never fail, so the only way out is the `break`. It runs at order 27, the same order we found with the for loop.

> <font color='green'>**Result**</font> A loop ends only when its condition becomes False or a `break` runs. Always ask: what makes this loop stop?

### <font color='purple'>Quiz 4</font>

**Question:** This loop never stops. Do not run it. Which change lets it finish?

```python
n = 10
while n > 0:
    n = n + 1
```

**Options:**
- A) Change `n = 10` to `n = 100`
- B) Change `n > 0` to `n >= 0`
- C) Change `n = n + 1` to `n = n - 1`
- D) Add `print(n)` inside the loop

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: n starts higher but still grows, so it stays above 0.
- **B)** Wrong: a value that keeps growing satisfies this check just as well.
- **C)** Correct: n now goes 9, 8, 7 down to 0, where `0 > 0` is False.
- **D)** Wrong: printing shows the values but does not change them, so the loop still never ends.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: the nightly job never finished, and the manager got no numbers. We now build a version that finishes, using each topic once.

> <font color='purple'>**1. How do we go through all 120 orders, and skip the cancelled ones?**</font>

A for loop over `range(1, 121)` visits every order (Topic 1), and `continue` skips every 7th order (Topic 3). The `if` check picks the branch for each order (Topic 3).

```python
total = 0
accepted = 0
for order in range(1, 121):
    if order % 7 == 0:
        continue
    accepted = accepted + 1
    total = total + 100 + (order * 37) % 251
print("Accepted:", accepted, "Total: Rs", total)
```

**Output**

```
Accepted: 103 Total: Rs 23935
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Visits every order from 1 to 120 (Topic 1).
- **Lines 4 and 5** Skip the cancelled orders (Topic 3).
- **Line 6** Counts each accepted order (Topic 4: this is the line the broken job lacked).
- **Line 7** Adds the amount of each accepted order (Topic 1).

> <font color='purple'>**2. How do we stop when the kitchen has 30 orders?**</font>

A while loop with the stop rule `accepted < 30` (Topic 2). Because `accepted` is changed inside the loop (Topic 4), the condition can become False.

```python
accepted = 0
order = 0
total = 0
while accepted < 30:
    order = order + 1
    if order % 7 == 0:
        continue
    accepted = accepted + 1
    total = total + 100 + (order * 37) % 251
print("Orders seen:", order, "Accepted:", accepted, "Total: Rs", total)
```

**Output**

```
Orders seen: 34 Accepted: 30 Total: Rs 7114
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** The stop rule (Topic 2).
- **Lines 6 and 7** Cancelled orders are skipped with `continue`, and do not count (Topic 3).
- **Line 8** The line that moves the counter towards 30, and removes the endless loop (Topic 4).
- **Line 10** Shows the final numbers once the loop has ended.

<p align="center"><img src="images/05_closing_rush.png" alt="Bar chart of the amounts of orders 1 to 34, with the cancelled orders greyed out and the loop stopping after order 34, when 30 orders are accepted" width="900"></p>

> <font color='purple'>**3. How can we check that this is right?**</font>

Trace the counter (Topic 4). Of orders 1 to 34, the cancelled ones are 7, 14, 21 and 28, which is 4 orders. So `accepted` is 34 - 4 = 30 after order 34, and the loop stops there.

### <font color='green'>Outcome</font>

| Dinner-rush job | Counter never changed | Counter changed in the loop |
|:--|:-:|:-:|
| Value of `accepted` after each pass | stays 0 | goes up by 1 for each accepted order |
| Does `accepted < 30` become False? | no | yes, after order 34 |
| Cancelled orders skipped | not reached | 4 (orders 7, 14, 21, 28) |
| Report reaches the manager | no | yes, Rs 7114 for 30 orders |

> <font color='green'>**Therefore,**</font> the report finishes because a loop's body changes the variable its condition checks, `continue` skips the cancelled orders, and a trace on a few passes confirms the count before the job runs.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: the loop never stops, because `accepted` stays 0. Compare it with learners' votes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| For loop over a sequence | `for value in range(...)` or over a string runs the body once per value; `range(1, 6)` stops before 6 |
| While loop with a stop rule | The condition is checked before each pass; the body must change what it checks |
| Skipping and stopping with continue and break | `continue` skips the rest of one pass; `break` ends the whole loop |
| Predicting the branch | Check conditions from the top; the first True branch runs and the rest are skipped |
| Tracing a variable | Write the variable's value after each pass, on paper or with `print` inside the loop |
| Loops that never end | Find the variable in the condition and see whether the body moves it the right way; never run a loop that cannot stop |
| **Practical value** | You can make a notebook repeat work for every row, skip the ones you do not need, stop at the right point and check each step before you run it |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
