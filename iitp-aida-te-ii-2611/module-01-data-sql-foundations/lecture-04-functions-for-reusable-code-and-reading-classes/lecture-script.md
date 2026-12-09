# <font color='#1d4ed8'>Lecture Script: Functions for Reusable Code and Reading Classes</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Write the fare rule once | Write a function that takes arguments and returns a computed value | 28 |
| 2 | Call it the right way | Call a function using positional and keyword arguments<br>Write a function with default parameter values | 30 |
| 3 | See what stays inside | Explain why a variable defined inside a function is not visible outside it | 25 |
| 4 | Read a class | Explain the difference between a class definition and an instance created from it | 22 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: spend the time on `return` in Topic 1 and on the order of arguments in Topic 2. Keep default values quick, because they follow the same call rules.
> Topic 4 is for reading only. Learners tell a class from an instance; they do not write classes.

---

## <font color='blue'>Scenario</font>

An Ola-style cab app has one fare rule. Three teams each pasted it into their own notebook. The base fare then went up from Rs 40 to Rs 50, and only some copies were changed.

| Notebook | What it does | Base fare inside the copy | Before / after the change |
|:--|:--|:-:|:--|
| Estimate screen | shows the fare before the rider books | Rs 40 | not changed |
| Receipt | bills the rider after the trip | Rs 50 | changed |
| Driver earnings | works out the driver's share | Rs 50 | changed |

**The fare rule:** base fare Rs 50, plus Rs 12 for each km, plus Rs 2 for each minute. A ride never costs less than Rs 80. A surge multiplier (1, 1.5 or 2) scales the fare at busy times.

> <font color="red">**🎯 Instructor Note**</font> Ola is only the setting. The fare rule, the Rs 40 to Rs 50 change and the 120 rides in `data/cab_rides.csv` are invented for teaching; make no claim about the real company's pricing.
> Learners type single-ride values into cells by hand; they do not open the file in code. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

A rider books a ride of 8 km that takes 25 minutes. The estimate screen still carries the old base fare and shows **Rs 186**. The receipt carries the new one and bills **Rs 196**. The rider complains, support refunds the Rs 10, and she stops trusting the estimate.

> <font color='purple'>**How do we write the fare rule once, call it with the right values, keep its working values tidy, and read the team's ride code that others have written?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "A teammate calls `fare(25, 8)` when the function expects `fare(8, 25)`. Does Python show an error, show the same fare, or show a different fare?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep writing Python in **Google Colab**. The same notebook carries from one topic to the next, so run the cells in order.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `def`, `return`, parameters | name a group of lines and send a value back |
| 2 | positional arguments, keyword arguments, `name=value` defaults | pass values by position or by name, and fill in a usual value |
| 3 | local variables, `NameError` | find out where a name can be used |
| 4 | `class`, instance, `self`, `.` | read code that builds objects from a class |

---

## <font color='blue'>How: Walking Through the Fare Rule</font>

```mermaid
flowchart LR
    A["Topic 1<br>Write fare() once"] --> B["Topic 2<br>Arguments and defaults"]
    B --> C["Topic 3<br>Variable scope"]
    C --> D["Topic 4<br>Read a class"]
    D --> E["Closing<br>One fare everywhere"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Write the Fare Rule Once</font> `28 min`

> <font color='purple'>**Instead of pasting the fare rule into three notebooks, can we write it once and use it anywhere?**</font>

You have already stored values in variables, made choices with `if` and `else`, and repeated lines with loops. Today you give a group of lines a name, so you write them once and use them as many times as you like.

A **function** is a named group of lines. You write it with `def` (short for define), a name, brackets and a colon. The lines inside are indented. The names in the brackets are **parameters**: they hold the values the function is given. `return` sends a value back to the line that called the function.

### <font color='green'>Example: the first fare function</font>

> <font color='purple'>**How do we write the fare rule as a function and get the fare for an 8 km, 25 minute ride?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 196, from 50 + 96 + 50. Defining the function shows nothing; only the call on line 4 prints.

```python
def fare(km, minutes):
    return 50 + 12 * km + 2 * minutes

print(fare(8, 25))
```

**Output**

```
196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `def` starts the function `fare`. `km` and `minutes` are its parameters.
- **Line 2** Works out the fare and sends it back with `return`. This line is indented, so it belongs to the function.
- **Line 4** Calls the function. The values `8` and `25` are the **arguments**. They fill `km` and `minutes`, and the returned 196 goes to `print`.

> <font color='green'>**Result**</font> The rule is written once, and `fare(8, 25)` gives Rs 196, the same number as the receipt.

### <font color='green'>Extending it: use the returned value</font>

> <font color='purple'>**Can we call the function twice and calculate with what it sends back?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 106, 310 and 204. A call such as `fare(3, 10)` is a value, so it can be stored in a variable.

```python
short_trip = fare(3, 10)
long_trip = fare(15, 40)
print("Short:", short_trip)
print("Long:", long_trip)
print("Difference:", long_trip - short_trip)
```

**Output**

```
Short: 106
Long: 310
Difference: 204
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Each call returns a number, and `=` stores it under a name.
- **Lines 3 to 5** The stored numbers print and subtract like any other numbers.

> <font color='green'>**Result**</font> The same function works for any ride. The returned value is an ordinary number that you can store and use.

### <font color='green'>Extending it: print is not return</font>

> <font color='purple'>**What does a variable hold if the function only prints and never returns?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 196 appears, then `answer holds: None`. Common guess: `answer holds: 196`.

```python
def show_fare(km, minutes):
    print(50 + 12 * km + 2 * minutes)

answer = show_fare(8, 25)
print("answer holds:", answer)
```

**Output**

```
196
answer holds: None
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `print` only shows the number on the screen. It does not send it back.
- **Line 4** A function with no `return` gives back `None`, Python's value for "nothing". That is what `answer` stores.
- **Line 5** Shows `None`.

> <font color='green'>**Result**</font> `print` is for people to read. `return` is for the next line of code to use.

### <font color='green'>Extending it: the minimum fare</font>

> <font color='purple'>**How do we make the function return Rs 80 for very short rides?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `80 196`. A 1 km, 3 minute ride works out to Rs 68, so the first `return` runs and the function stops there.

```python
def fare(km, minutes):
    total = 50 + 12 * km + 2 * minutes
    if total < 80:
        return 80
    return total

print(fare(1, 3), fare(8, 25))
```

**Output**

```
80 196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Stores the working fare in `total`.
- **Lines 3 and 4** If the fare is below 80, `return 80` sends back 80 and the function ends.
- **Line 5** Reached only when the `if` did not return, so it sends back `total`.
- **Line 7** Prints two fares on one line.

> <font color='green'>**Result**</font> `return` ends the function at once. The new `fare` replaces the old one, so every call below uses the minimum-fare rule.

<p align="center"><img src="images/01_fare_by_distance.png" alt="Scatter chart of fare against distance for 86 rides with no surge. Fares rise with distance, and 7 rides sit on the Rs 80 minimum line" width="900"></p>

> <font color='green'>**Result**</font> Applied to the 86 rides in the file with no surge (chart), fares rise with distance, and 7 of those rides sit on the Rs 80 minimum.

### <font color='purple'>Quiz 1</font>

**Question:** A function is defined as `def fee(km): return 12 * km`. What does `print(fee(5) + 10)` show?

**Options:**
- A) `60`
- B) `70`
- C) `None`
- D) An error, because a function call cannot be used in a sum

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `fee(5)` is 60, but the `+ 10` is still added.
- **B)** Correct: `fee(5)` returns 60, and 60 + 10 is 70.
- **C)** Wrong: `None` appears only when a function has no `return`. This one returns a number.
- **D)** Wrong: a call that returns a number can be used anywhere a number can.

---

## <font color='blue'>Topic 2: Call It the Right Way</font> `30 min`

> <font color='purple'>**Now that `fare` exists, what happens if a teammate gives it the values in the wrong order?**</font>

Python matches the values in a call to the parameters in two ways. By **position**: the first value goes to the first parameter, the second to the second. By **name**: you write `name=value`, and the order no longer matters.

### <font color='green'>Example: positional arguments</font>

> <font color='purple'>**What does `fare` return when the two values are swapped?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: 196, then 366, with no error. In the second call `km` is 25 and `minutes` is 8, so the fare is 50 + 300 + 16.

```python
print(fare(8, 25))
print(fare(25, 8))
```

**Output**

```
196
366
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Positional call: `8` goes to `km` and `25` goes to `minutes`.
- **Line 2** Same two numbers in the other order: `25` goes to `km` and `8` goes to `minutes`.

> <font color='green'>**Result**</font> Python gives no error and no warning. It sends the 366 on to the bill. Positional calls depend on the order in the function line.

<p align="center"><img src="images/02_swapped_arguments.png" alt="Grouped bars for rides R3001 to R3006. The swapped call gives a much higher fare for every ride, for example Rs 366 instead of Rs 196 for R3001" width="900"></p>

> <font color='#b45309'>**Common mistake**</font> Swapping two numbers of the same kind. In the file of 120 rides, the swapped call gives a different fare for every ride. Check the order, or call by name.

### <font color='green'>Extending it: keyword arguments</font>

> <font color='purple'>**How do we make the call safe from a mix-up in order?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 196 three times. Ask which call mixes the two styles. Common guess: only the first line is correct.

```python
print(fare(km=8, minutes=25))
print(fare(minutes=25, km=8))
print(fare(8, minutes=25))
```

**Output**

```
196
196
196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Both values are passed by name.
- **Line 2** The order is changed, but the names tell Python where each value goes.
- **Line 3** The first value is positional and the second is a keyword. This is allowed.

> <font color='green'>**Result**</font> With names, the call reads like a sentence and the order stops mattering.

### <font color='green'>Extending it: a missing argument</font>

> <font color='purple'>**What happens if we give only one of the two values?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error and nothing printed. Ask learners to name the missing value from the message.

```python
print(fare(8))
```

**Output** (last line of the error)

```
TypeError: fare() missing 1 required positional argument: 'minutes'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `8` goes to `km`. Nothing is left for `minutes`, so Python stops and names the missing parameter.

> <font color='green'>**Result**</font> This error is helpful: it says which value is missing. Every parameter in this `fare` needs a value.

### <font color='green'>Extending it: the order of the two styles</font>

> <font color='purple'>**Can a name come first and a position after it?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error before anything runs. Rule: positional values first, keyword values after.

```python
print(fare(km=8, 25))
```

**Output** (last line of the error)

```
SyntaxError: positional argument follows keyword argument
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `km=8` is a keyword argument, so a plain `25` after it has no place to go.

> <font color='green'>**Result**</font> Write positional arguments first, then keyword arguments.

### <font color='green'>Extending it: a default value</font>

> <font color='purple'>**How do we add a surge multiplier that most rides do not need?**</font>

A **default value** is written in the function line as `name=value`. If the caller gives no value, Python uses the default.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 196, then 294.0. The first call uses the default 1. The second gives a decimal, because multiplying by the float 1.5 gives a float.

```python
def fare(km, minutes, surge=1):
    total = (50 + 12 * km + 2 * minutes) * surge
    if total < 80:
        return 80
    return total

print(fare(8, 25))
print(fare(8, 25, 1.5))
```

**Output**

```
196
294.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `surge=1` gives the new parameter a default. Parameters with a default come after the ones without.
- **Line 2** Multiplies the whole fare by `surge`.
- **Line 7** No third value, so `surge` is 1 and the fare is unchanged.
- **Line 8** The third value replaces the default.

> <font color='green'>**Result**</font> Old calls such as `fare(8, 25)` still work, and busy-time calls add one value.

> <font color='#b45309'>**Common mistake**</font> Putting a parameter with a default before one without, as in `def fare(surge=1, km, minutes)`. Python stops with a `SyntaxError`. Keep the defaults at the end.

### <font color='green'>Extending it: a default by name</font>

> <font color='purple'>**How do we set the surge by name, and can we also pass the default value ourselves?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 392, then 196. Passing `surge=1` gives the same answer as leaving it out.

```python
print(fare(8, 25, surge=2))
print(fare(km=8, minutes=25, surge=1))
```

**Output**

```
392
196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Two positional values and one keyword. The result is 196 times 2.
- **Line 2** Giving the default value yourself has the same effect as leaving it out.

> <font color='green'>**Result**</font> Keyword arguments and defaults work together. Name the value you want to change and leave the rest.

<p align="center"><img src="images/03_surge_default.png" alt="Bars of the fare for an 8 km, 25 minute ride: Rs 196 at surge 1, Rs 294 at surge 1.5 and Rs 392 at surge 2" width="900"></p>

### <font color='purple'>Quiz 2</font>

**Question:** The function is `def fare(km, minutes, surge=1)`. Which call gives the same fare as `fare(8, 25, 2)`?

**Options:**
- A) `fare(2, 8, 25)`
- B) `fare(surge=2, 8, 25)`
- C) `fare(8, 25, surge=1)`
- D) `fare(minutes=25, surge=2, km=8)`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: positional values go in the order of the parameters, so `km` would be 2.
- **B)** Wrong: a positional value cannot follow a keyword value, so this is a `SyntaxError`.
- **C)** Wrong: `surge=1` gives Rs 196, not the Rs 392 of `surge=2`.
- **D)** Correct: every value is named, so the order does not matter. `km=8`, `minutes=25` and `surge=2` give 392.

---

## <font color='blue'>Topic 3: See What Stays Inside</font> `25 min`

> <font color='purple'>**Inside `fare`, we named a working value `total`. Can the rest of the notebook see it?**</font>

When a function runs, the names it creates (its parameters and the variables it assigns) are **local**: they exist only while the function runs. When it ends, they are gone. The rest of the notebook cannot use them.

### <font color='green'>Example: a variable that is not visible outside</font>

> <font color='purple'>**Can we print `total` after calling `fare`?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `Fare is 196`, then an error. Common guess: it prints 196 again.

```python
result = fare(8, 25)
print("Fare is", result)
print(total)
```

**Output** (the printed line, then the last line of the error)

```
Fare is 196
NameError: name 'total' is not defined
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The call runs the function. Inside it, `total` is created, used and then removed. Only the returned 196 comes out, and `result` stores it.
- **Line 2** Works, because `result` was created outside the function.
- **Line 3** `total` existed only inside `fare`, so Python cannot find it.

> <font color='green'>**Result**</font> A variable made inside a function is not visible outside it. To use a value outside, `return` it and store it, as `result` does.

### <font color='green'>Extending it: the same name outside</font>

> <font color='purple'>**If the notebook also has a variable called `total`, does the function change it?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 196, then 1000. Common guess: 196 twice, because both are called `total`.

```python
total = 1000
print(fare(8, 25))
print(total)
```

**Output**

```
196
1000
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Creates `total` outside the function.
- **Line 2** The function makes its own `total` while it runs. It is a different variable that happens to have the same name.
- **Line 3** The outside `total` is still 1000.

> <font color='green'>**Result**</font> The two `total` variables are separate. The function cannot overwrite a notebook variable by creating a local one of the same name.

### <font color='green'>Extending it: parameters are local too</font>

> <font color='purple'>**Is `km`, the name in the function line, visible outside?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a `NameError`. The ride's `8` came in as an argument, but the name `km` belongs to the function.

```python
print(km)
```

**Output** (last line of the error)

```
NameError: name 'km' is not defined
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** No variable `km` was created in the notebook, so Python cannot find it. The parameter lived only inside `fare`.

> <font color='green'>**Result**</font> Parameters follow the same rule as other names made inside a function.

> <font color='#b45309'>**Common mistake**</font> Writing `fare(8, 25)` on its own line and then using `total` below it. Store what the function returns, as in `result = fare(8, 25)`.

### <font color='purple'>Quiz 3</font>

**Question:** What happens when this code runs?

```python
def total_fare(km):
    amount = 12 * km
    return amount

total_fare(5)
print(amount)
```

**Options:**
- A) A `NameError`, because `amount` exists only inside the function
- B) It prints 60, because the function calculated `amount`
- C) It prints `None`, because the result was not stored
- D) It prints 5, the value that was passed in

**Correct Answer:** A

**Explanation:**
- **A)** Correct: `amount` is local, and nothing outside the function made a variable with that name.
- **B)** Wrong: the function did calculate 60, but its local names are removed when it ends.
- **C)** Wrong: `None` comes from a function that does not return. Here the name `amount` does not exist at all.
- **D)** Wrong: the 5 belongs to the parameter `km`, and `print(amount)` never looks at it.

---

## <font color='blue'>Topic 4: Read a Class</font> `22 min`

> <font color='purple'>**A teammate's file has a block that starts with `class`. How do we tell what it describes and what it creates?**</font>

Not every function sits alone. Code written by others often groups values and functions into a **class**. In this topic you only read classes. You do not write them.

A **class definition** is a plan. It says what a ride holds and what it can do, but it makes no ride. An **instance** is one real ride made from that plan. Each instance keeps its own values.

### <font color='green'>Example: a class and one instance</font>

> <font color='purple'>**What does the code below describe, and what does it create?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `8 25 196`. Lines 1 to 6 only describe; the ride is created on line 8. Ask learners to point to the definition and to the instance.

```python
class Ride:
    def __init__(self, km, minutes):
        self.km = km
        self.minutes = minutes
    def fare(self):
        return 50 + 12 * self.km + 2 * self.minutes

trip = Ride(8, 25)
print(trip.km, trip.minutes, trip.fare())
```

**Output**

```
8 25 196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `class Ride:` starts the class definition. Running it creates no ride.
- **Lines 2 to 4** `__init__` is a special function that runs by itself whenever an instance is created. `self` means "the instance being made", so `self.km` stores the value on that instance.
- **Lines 5 and 6** `fare` is a function inside the class. It reads that instance's own `km` and `minutes`.
- **Line 8** `Ride(8, 25)` creates an instance, and `trip` is its name.
- **Line 9** A dot reads a value stored on the instance (`trip.km`) or runs one of its functions (`trip.fare()`).

| What you see | What it is |
|:--|:--|
| `class Ride:` and the lines under it | the class definition, the plan |
| `Ride(8, 25)` | a call that creates an instance |
| `trip` | the instance, one ride |
| `trip.km` | a value stored on that instance |
| `trip.fare()` | a function run for that instance |

> <font color='green'>**Result**</font> The class definition describes a ride. The instance `trip` is one ride of 8 km and 25 minutes, and its fare is Rs 196, the same as `fare(8, 25)`.

### <font color='green'>Extending it: two instances from one class</font>

> <font color='purple'>**What changes when we create a second ride from the same class?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `196 106`, the class name in the type line, then `8 3`. Each instance keeps its own values.

```python
trip_a = Ride(8, 25)
trip_b = Ride(3, 10)
print(trip_a.fare(), trip_b.fare())
print(type(trip_a))
print(trip_a.km, trip_b.km)
```

**Output**

```
196 106
<class '__main__.Ride'>
8 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Two instances from the same definition. Each gets the values given in its brackets.
- **Line 3** Each instance works out its own fare.
- **Line 4** `type` shows that `trip_a` is an instance of `Ride`. Colab shows `__main__` for classes written in the notebook.
- **Line 5** The two instances hold different values of `km`.

> <font color='green'>**Result**</font> One class definition can make many instances. The instances do not share values.

<p align="center"><img src="images/04_class_and_instances.png" alt="Diagram: the class Ride definition on the left, with arrows to two instances. trip_a holds 8 km and 25 minutes with fare 196. trip_b holds 3 km and 10 minutes with fare 106" width="900"></p>

### <font color='green'>Extending it: asking the definition for a ride value</font>

> <font color='purple'>**Does the class definition itself hold a `km` value?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. The definition is the plan; the values live on the instances.

```python
print(Ride.km)
```

**Output** (last line of the error)

```
AttributeError: type object 'Ride' has no attribute 'km'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `Ride` is the definition, and no ride has been made from it in this line. It holds no `km`, so Python reports a missing attribute.

> <font color='green'>**Result**</font> Values such as `km` belong to instances like `trip_a`, not to the definition `Ride`.

> <font color='#b45309'>**Common mistake**</font> Calling the class and the instance by the same word. `Ride` is the plan. `trip` is one ride. When you read a file, look for `Ride(...)` with brackets to find where instances are created.

### <font color='purple'>Quiz 4</font>

**Question:** The class `Ride` from this topic is defined, and then `trip = Ride(3, 10)` runs. Which statement is true?

**Options:**
- A) `Ride` is the instance and `trip` is the class definition
- B) `Ride.km` gives 3, the same as `trip.km`
- C) `trip` is an instance made from the class `Ride`, and `trip.km` gives 3
- D) Running `Ride(8, 25)` changes `trip.km` to 8

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: it is the other way round. `Ride` is the definition and `trip` is the instance.
- **B)** Wrong: `Ride.km` raises an `AttributeError`, because the definition holds no `km`.
- **C)** Correct: `Ride(3, 10)` creates the instance `trip`, and it stores `km` as 3.
- **D)** Wrong: `Ride(8, 25)` creates a new, separate instance. The earlier `trip` keeps its own values.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: the estimate showed Rs 186 and the receipt Rs 196 for the same ride. We now fix it, using each topic once.

> <font color='purple'>**1. How do the three notebooks get the same rule?**</font>

They all call one function, written once with `def` and `return` (Topic 1). Its surge parameter has a default, so old calls still work (Topic 2).

```python
def fare(km, minutes, surge=1):
    total = (50 + 12 * km + 2 * minutes) * surge
    if total < 80:
        return 80
    return total

for km in range(1, 5):
    print("Ride of", km, "km:", fare(km, 3 * km + 4))
```

**Output**

```
Ride of 1 km: 80
Ride of 2 km: 94
Ride of 3 km: 112
Ride of 4 km: 130
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The function line with a default value for `surge` (Topic 2).
- **Lines 2 to 5** `total` is a local working value, and `return` sends the fare back (Topics 1 and 3).
- **Line 7** A `for` loop from an earlier session runs the same function for four distances.
- **Line 8** One call each time. The 1 km ride is raised to the Rs 80 minimum.

> <font color='purple'>**2. How do we call it so the estimate and the receipt agree?**</font>

```python
estimate = fare(km=8, minutes=25)
receipt = fare(km=8, minutes=25)
print(estimate, receipt)
print(estimate == receipt)
```

**Output**

```
196 196
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Both notebooks call by name, so a swapped order cannot slip in (Topic 2).
- **Line 4** A comparison from an earlier session confirms that the two fares match.

> <font color='purple'>**3. What do the notebooks see of the function's working values?**</font>

Only what the function returns. `total` stays inside, so no notebook can read it or overwrite its own variable by mistake (Topic 3).

> <font color='purple'>**4. How do we read the ride code a teammate sends?**</font>

```python
trip = Ride(8, 25)
print(type(trip), trip.fare())
```

**Output**

```
<class '__main__.Ride'> 196
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `Ride(8, 25)` creates an instance from the class definition written in Topic 4.
- **Line 2** The type shows that `trip` is an instance of `Ride`, and `fare()` gives its fare, the same Rs 196.

<p align="center"><img src="images/05_copies_vs_function.png" alt="Bars for 120 rides. With three pasted copies, estimate and receipt agree for 7 rides and differ for 113. With one function, they agree for all 120 and differ for none" width="900"></p>

### <font color='green'>Outcome</font>

| Ride of 8 km, 25 minutes | Three pasted copies | One function for all |
|:--|:-:|:-:|
| Estimate screen | Rs 186 | Rs 196 |
| Receipt | Rs 196 | Rs 196 |
| Rides where estimate and receipt differ (out of 120) | 113 | 0 |
| Gap between receipts and estimates over the 120 rides | Rs 1,342 | Rs 0 |

> <font color='green'>**Therefore,**</font> the cab app should keep the fare rule in one function, call it by name so values cannot be swapped, and return the fare instead of leaving a working value inside. Then a change to the base fare is made once and every notebook shows the same fare. Instances made from a class, such as `Ride`, each hold their own values.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: `fare(25, 8)` gives a different fare (Rs 366 against Rs 196), with no error. Compare it with learners' votes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Function with arguments and return | `def` names a group of lines; parameters take values; `return` sends a value back and ends the function |
| Positional and keyword arguments | Positional values match by order; `name=value` matches by name; positional values come first |
| Default parameter values | `name=value` in the function line is used when the caller gives nothing; defaults come last |
| Variable scope | Names made inside a function exist only while it runs; `return` is the way out |
| Class and instance | The class definition is the plan; an instance, made with `Ride(...)`, is one object with its own values |
| **Practical value** | You can write a rule once, call it safely from many notebooks and read a class in code written by others |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
