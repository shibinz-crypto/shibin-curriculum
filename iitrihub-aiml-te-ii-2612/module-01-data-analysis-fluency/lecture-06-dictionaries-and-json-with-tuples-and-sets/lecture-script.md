# <font color='#1d4ed8'>Lecture Script: Dictionaries and JSON with Tuples and Sets</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Keep each parcel detail under its own name | Build a dictionary of key-value pairs, retrieving a value by its key | 25 |
| 2 | Look things up safely | Retrieve a dictionary value with get, supplying a fallback for a missing key<br>Write a membership test using the in operator on a list and a dictionary | 30 |
| 3 | Group values and remove repeats | Write a tuple and unpack it into named variables<br>Build a set to remove duplicate values from a list | 25 |
| 4 | Read the courier reply | Classify JSON values by the Python types they become when parsed | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: spend the time on key lookup, `get` against square brackets, and what `null` becomes. Keep the tuple errors quick.
> Run the cells in order in one notebook, because later cells use names made in earlier ones.

---

## <font color='blue'>Scenario</font>

A support agent at a Delhivery-style parcel delivery company follows one parcel, **PD1002**, sent to a customer called Meera.

**Yesterday** &nbsp;PD1002 is booked and scanned at the Surat hub.

**09:10** &nbsp;PD1002 is scanned at the Nagpur hub.

**09:25** &nbsp;It is scanned at the Nagpur hub a second time, on another machine.

**14:20** &nbsp;It reaches the Pune hub. Its status is now **At Hub**.

**16:00** &nbsp;Meera calls: "Has my parcel been delivered?"

**16:01** &nbsp;The agent's notebook answers: **Delivered**.

> <font color="red">**🎯 Instructor Note**</font> Delhivery is only the setting; make no claim about the real company. All parcels, people, addresses and times are invented for teaching.
> The 120 parcels in `data/parcels.json` feed the charts. Learners type small values into cells and do not open the file. Chart-drawing code is not shown.

---

## <font color='blue'>Problem Statement</font>

The agent's notebook kept three parcel ids in one list and their statuses in another, matched by position. Before the call, someone put only the status list into A to Z order. The ids stayed where they were. Index 1 still held `PD1002`, but the status at index 1 was now another parcel's: `Delivered`.

Meera was told her parcel was delivered. She searched the building, asked her neighbours and then raised a complaint, while the parcel was still at the Pune hub.

> <font color='purple'>**How do we keep each parcel's details together, look them up safely, and read the reply that the courier system sends?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "A courier reply says `\"delivered_on\": null`. What will Python hold: the text `'null'`, the number `0`, or `None`?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

We keep writing Python in **Google Colab**, in a new notebook.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | dictionary `{key: value}`, `[key]` | store values under names and read them back by name |
| 2 | `get`, `in` | ask for a value or check for it without stopping the program |
| 3 | tuple `( )`, unpacking, `set` | keep a fixed group together and keep each value once |
| 4 | `json.loads` | turn JSON text into Python values |

---

## <font color='blue'>How: Walking Through Meera's Parcel</font>

```mermaid
flowchart LR
    A["Topic 1<br>Dictionaries"] --> B["Topic 2<br>get and in"]
    B --> C["Topic 3<br>Tuples and sets"]
    C --> D["Topic 4<br>JSON"]
    D --> E["Closing<br>The right answer for Meera"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Keep Each Detail Under Its Own Name</font> `25 min`

> <font color='purple'>**Two lists matched by position came apart after one sort. Can we store each value next to the name it belongs to?**</font>

In the last session you kept values in a list, read them by position with an index, and put them in order with `sorted`. Position works well for a row of similar things. A parcel has different details, and each needs its own name.

A **dictionary** stores **key-value pairs**. The **key** is the name you look up, and the **value** is what is stored under it. You write it with curly brackets, a colon between each key and value, and commas between pairs.

### <font color='green'>Example: one parcel as a dictionary</font>

> <font color='purple'>**How do we store Meera's parcel and read its status by name?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `At Hub`, then `Pune 2.5`. Ask learners to point to one key and its value.

```python
parcel = {
    "parcel_id": "PD1002",
    "city": "Pune",
    "status": "At Hub",
    "weight_kg": 2.5,
}
print(parcel["status"])
print(parcel["city"], parcel["weight_kg"])
```

**Output**

```
At Hub
Pune 2.5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `{` starts the dictionary, and `parcel` is its name.
- **Lines 2 to 5** Four pairs. Each key is a string. A value can be a string, a number or another type.
- **Line 6** `}` closes the dictionary.
- **Line 7** `parcel["status"]` asks for the value stored under the key `"status"`.
- **Line 8** Two more lookups by key.

| Key | Value | Type of the value |
|:--|:--|:--|
| `"parcel_id"` | `"PD1002"` | str |
| `"city"` | `"Pune"` | str |
| `"status"` | `"At Hub"` | str |
| `"weight_kg"` | `2.5` | float |

> <font color='green'>**Result**</font> We read each value by its name. We never had to remember its position.

### <font color='green'>Extending it: add and change a pair</font>

> <font color='purple'>**The hub weighs the parcel again and starts counting delivery attempts. How do we record that?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the dictionary with weight 2.6 and `attempts` at the end, then 5. Common guess: a second `weight_kg` pair appears.

```python
parcel["weight_kg"] = 2.6
parcel["attempts"] = 0
print(parcel)
print(len(parcel))
```

**Output**

```
{'parcel_id': 'PD1002', 'city': 'Pune', 'status': 'At Hub', 'weight_kg': 2.6, 'attempts': 0}
5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The key `"weight_kg"` already exists, so its value is replaced.
- **Line 2** The key `"attempts"` is new, so a pair is added.
- **Line 3** Prints the whole dictionary. Python shows strings in single quotes.
- **Line 4** `len` counts the pairs.

> <font color='green'>**Result**</font> The same `[key] = value` line adds a new pair or replaces an old value. A key appears only once in a dictionary.

### <font color='green'>Extending it: one dictionary for many parcels</font>

> <font color='purple'>**How do we store statuses so that sorting can never separate an id from its status?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `At Hub`, then `At Hub In Transit`.

```python
status_of = {"PD1001": "Out for Delivery", "PD1002": "At Hub", "PD1003": "Delivered"}
print(status_of["PD1002"])
status_of["PD1004"] = "In Transit"
print(status_of["PD1002"], status_of["PD1004"])
```

**Output**

```
At Hub
At Hub In Transit
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Here each key is a parcel id and each value is that parcel's status.
- **Line 2** Looks up Meera's parcel by its id.
- **Line 3** Adds a fourth parcel.
- **Line 4** The earlier lookup still gives the same answer.

> <font color='green'>**Result**</font> Each status is tied to its id, so adding more parcels does not move it anywhere.

<p align="center"><img src="images/01_position_vs_key.png" alt="Two panels. Left: ids and statuses in two lists, where sorting the status list puts Delivered next to PD1002. Right: a dictionary where PD1002 stays linked to At Hub" width="900"></p>

### <font color='green'>Extending it: a key that is not there</font>

> <font color='purple'>**What happens if we ask for a detail that was never stored?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Common guess: an empty value. Keep this error on screen for the next topic.

```python
print(parcel["landmark"])
```

**Output** (last line of the error)

```
KeyError: 'landmark'
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `parcel` has no key `"landmark"`, so Python stops with a `KeyError` that names the missing key.

> <font color='green'>**Result**</font> Square brackets need the key to exist.

> <font color='#b45309'>**Common mistake**</font> Typing a key in a different case, such as `parcel["City"]`. Keys must match exactly, so `"City"` and `"city"` are different keys.

### <font color='purple'>Quiz 1</font>

**Question:** What does this code print?

```python
fee = {"Pune": 40, "Kochi": 60}
fee["Pune"] = 55
fee["Surat"] = 50
print(fee["Pune"] + fee["Surat"])
```

**Options:**
- A) `90`
- B) `95`
- C) `105`
- D) An error, because `"Surat"` was not in the dictionary at the start

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: 90 uses the old Pune value 40, but line 2 replaced it with 55.
- **B)** Wrong: 95 is 40 + 55, which adds the two Pune values and leaves out Surat.
- **C)** Correct: Pune is now 55 and Surat is 50, so the sum is 105.
- **D)** Wrong: assigning to a new key adds the pair. Only reading a missing key raises `KeyError`.

---

## <font color='blue'>Topic 2: Look Things Up Safely</font> `30 min`

> <font color='purple'>**One missing detail stopped the cell with a `KeyError`. How do we ask without stopping the program?**</font>

Not every parcel has a landmark. In the file of 120 invented parcels, only 32 have one. A lookup must work for the other 88 too.

`get` is a dictionary method. `parcel.get(key)` gives the value if the key exists, and `None` (Python's value for "nothing") if it does not. A second value inside the brackets is the **fallback**, given back in place of `None`.

### <font color='green'>Example: asking with get</font>

> <font color='purple'>**What does `get` give for a key that exists and for one that does not?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Pune`, `None`, then `No landmark given`. Common guess: the second line raises an error.

```python
print(parcel.get("city"))
print(parcel.get("landmark"))
print(parcel.get("landmark", "No landmark given"))
```

**Output**

```
Pune
None
No landmark given
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The key exists, so `get` gives its value.
- **Line 2** The key is missing and no fallback is given, so the answer is `None`.
- **Line 3** The key is missing, so the fallback text is given.

> <font color='green'>**Result**</font> `get` never raises `KeyError` for a missing key. You choose what comes back.

<p align="center"><img src="images/02_landmark_get.png" alt="Bar chart of 120 parcels: 32 have a landmark key, so get returns the landmark, and 88 do not, so get returns the fallback" width="900"></p>

### <font color='green'>Extending it: get does not add the key</font>

> <font color='purple'>**After using a fallback, is the landmark now stored in the dictionary?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `No landmark given`, then 5. Common guess: 6, because learners think the fallback was saved.

```python
note = parcel.get("landmark", "No landmark given")
print(note)
print(len(parcel))
```

**Output**

```
No landmark given
5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Stores what `get` gives back under the name `note`.
- **Line 2** Shows the fallback text.
- **Line 3** `parcel` still has five pairs.

> <font color='green'>**Result**</font> `get` only reads. The dictionary is unchanged.

### <font color='green'>Extending it: count hub scans with get</font>

> <font color='purple'>**PD1002 was scanned at several hubs. How many times at each one?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: Surat 1, Nagpur 2, Pune 1. Trace the first two passes on screen.

```python
hubs = ["Surat", "Nagpur", "Nagpur", "Pune"]
scans = {}
for hub in hubs:
    scans[hub] = scans.get(hub, 0) + 1
print(scans)
```

**Output**

```
{'Surat': 1, 'Nagpur': 2, 'Pune': 1}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The list of scans, in the order they happened.
- **Line 2** `{}` is an empty dictionary.
- **Line 3** A `for` loop visits each hub name.
- **Line 4** `scans.get(hub, 0)` is the count so far, or 0 the first time. Adding 1 and storing it updates the count.
- **Line 5** Shows one pair for each hub.

> <font color='green'>**Result**</font> The fallback 0 lets one line handle both a new hub and a hub seen before.

### <font color='green'>Extending it: in checks the keys of a dictionary</font>

> <font color='purple'>**Before answering a caller, how do we check that the parcel id exists?**</font>

The `in` operator asks whether something is there, and answers `True` or `False`.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `True`, `False`, `False`. Common guess for the third: `True`, because "At Hub" is in the dictionary.

```python
print("PD1002" in status_of)
print("PD1099" in status_of)
print("At Hub" in status_of)
```

**Output**

```
True
False
False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `PD1002` is a key.
- **Line 2** `PD1099` is not a key.
- **Line 3** `At Hub` is a value, not a key. On a dictionary, `in` looks only at the keys.

> <font color='green'>**Result**</font> Use `key in dictionary` to test whether a key exists.

### <font color='green'>Extending it: in on a list</font>

> <font color='purple'>**The company delivers to four cities. Is the city a caller typed one of them?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `False`, then `True`. Ask why `"  pune "` fails: spaces and a small p.

```python
serviceable = ["Pune", "Jaipur", "Kochi", "Indore"]
typed = "  pune "
print(typed in serviceable)
print(typed.strip().title() in serviceable)
```

**Output**

```
False
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A list of the cities served.
- **Line 2** The city as typed, with extra spaces and a small first letter.
- **Line 3** On a list, `in` looks for an item that is exactly equal. No item matches.
- **Line 4** `strip` and `title`, from the last session, turn the text into `Pune` before the test.

> <font color='green'>**Result**</font> On a list, `in` checks the items. Clean typed text before testing it.

### <font color='green'>Extending it: a safe tracking function</font>

> <font color='purple'>**How do we give a clear answer for both a known and an unknown id?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `At Hub`, then `Unknown parcel id`. Ask how `get` could do the same in one line.

```python
def track(parcel_id):
    if parcel_id in status_of:
        return status_of[parcel_id]
    return "Unknown parcel id"

print(track("PD1002"))
print(track("PD1099"))
```

**Output**

```
At Hub
Unknown parcel id
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 to 4** If the id is a key, return its status. Otherwise return a clear message.
- **Line 6** A known id.
- **Line 7** An unknown id gets the message, not an error.

> <font color='green'>**Result**</font> The function never stops on an unknown id. `status_of.get(parcel_id, "Unknown parcel id")` gives the same two answers.

> <font color='#b45309'>**Common mistake**</font> Using a fallback that looks like real data, such as `"Delivered"`. The caller cannot tell it apart from a stored status. Make the fallback say that nothing was found.

### <font color='purple'>Quiz 2</font>

**Question:** What does this code print?

```python
extra = {"Pune": 0}
print(extra.get("Pune", 5), extra.get("Kochi", 5), "Kochi" in extra)
```

**Options:**
- A) `5 5 False`
- B) `0 5 False`
- C) `0 5 True`
- D) A `KeyError`, because `"Kochi"` is not a key

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `"Pune"` exists, so its stored value 0 is given. The fallback is only for a missing key.
- **B)** Correct: Pune gives 0, Kochi gives the fallback 5, and Kochi is still not a key.
- **C)** Wrong: `get` does not add `"Kochi"` to the dictionary.
- **D)** Wrong: `get` does not raise `KeyError` for a missing key.

---

## <font color='blue'>Topic 3: Group Values and Remove Repeats</font> `25 min`

> <font color='purple'>**A single scan has an id, a hub and an hour, and the hub list repeats Nagpur. What holds a fixed group, and what drops repeats?**</font>

A **tuple** is an ordered group of values written in round brackets. Once made, it cannot be changed. **Unpacking** puts its values into separate names in one line.

### <font color='green'>Example: one scan as a tuple</font>

> <font color='purple'>**How do we keep the three parts of a scan together and then name them?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the tuple in brackets, then the sentence. The hour 9 is the 09:10 scan in the story.

```python
scan = ("PD1002", "Nagpur", 9)
parcel_id, hub, hour = scan
print(scan)
print(parcel_id, "was at", hub, "at hour", hour)
```

**Output**

```
('PD1002', 'Nagpur', 9)
PD1002 was at Nagpur at hour 9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Round brackets make a tuple of three values.
- **Line 2** Unpacking: the first value goes to `parcel_id`, the second to `hub`, the third to `hour`.
- **Line 3** Prints the whole tuple.
- **Line 4** Uses the three names.

> <font color='green'>**Result**</font> Named variables are easier to read than `scan[0]`, `scan[1]` and `scan[2]`.

### <font color='green'>Extending it: a tuple cannot be changed</font>

> <font color='purple'>**Can we correct the hub inside the tuple?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. A list would allow this change; a tuple does not.

```python
scan[1] = "Pune"
```

**Output** (last line of the error)

```
TypeError: 'tuple' object does not support item assignment
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Tries to replace the item at index 1. Python refuses.

> <font color='green'>**Result**</font> Use a tuple for a record that should stay as it was made, such as a scan that already happened.

### <font color='green'>Extending it: the names must match the values</font>

> <font color='purple'>**What if we give only two names for three values?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Ask learners to count the names and the values.
> Newer Python versions add `, got 3` inside the brackets; the meaning is the same.

```python
parcel_id, hub = scan
```

**Output** (last line of the error)

```
ValueError: too many values to unpack (expected 2)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Two names are waiting, but `scan` holds three values.

> <font color='green'>**Result**</font> In unpacking like this, write one name for each value.

### <font color='green'>Extending it: a function that returns two values</font>

> <font color='purple'>**Can one function send back both the city and the status?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Pune is the city, status At Hub`. Point out that the comma after `return` builds a tuple.

```python
def city_and_status(record):
    return record["city"], record["status"]

city, state = city_and_status(parcel)
print(city, "is the city, status", state)
```

**Output**

```
Pune is the city, status At Hub
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Two values separated by a comma are returned as one tuple.
- **Line 4** Unpacks the returned tuple into `city` and `state`.
- **Line 5** Uses both.

> <font color='green'>**Result**</font> A function returns one tuple, and unpacking opens it into two names.

### <font color='green'>Extending it: remove duplicate hubs with a set</font>

> <font color='purple'>**Which different hubs did PD1002 pass through?**</font>

A **set** keeps each value only once. `set(a_list)` builds one from a list. A set has no positions, so use `sorted` when you need an ordered list back.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat. Expected: `4 3`, then three hubs in A to Z order, then `True`.

```python
unique_hubs = set(hubs)
print(len(hubs), len(unique_hubs))
print(sorted(unique_hubs))
print("Nagpur" in unique_hubs)
```

**Output**

```
4 3
['Nagpur', 'Pune', 'Surat']
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a set from the list of scans. The second Nagpur is dropped.
- **Line 2** The list has 4 items and the set has 3.
- **Line 3** `sorted` gives a new list in A to Z order.
- **Line 4** `in` works on a set too.

> <font color='green'>**Result**</font> PD1002 passed through three different hubs. The list `hubs` still holds all four scans.

<p align="center"><img src="images/03_hub_scans_set.png" alt="Bar chart of 339 hub scans across 120 parcels, spread over eight hubs from Lucknow with 36 to Indore with 48. A set of all the scans holds 8 values" width="900"></p>

> <font color='green'>**Result**</font> Across all 120 parcels in the file (chart), there are 339 scans, but a set of them holds only 8 hub names.

### <font color='green'>Extending it: a set has no positions</font>

> <font color='purple'>**Can we ask a set for its first item?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an error. Do not rely on the order in which a set prints.

```python
print(unique_hubs[0])
```

**Output** (last line of the error)

```
TypeError: 'set' object is not subscriptable
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Square brackets with a position do not work on a set. "Not subscriptable" means it cannot be indexed.

> <font color='green'>**Result**</font> To read by position, make a list first, for example with `sorted`.

### <font color='green'>Extending it: clean before you make the set</font>

> <font color='purple'>**Typed city names differ in case and spaces. Will a set treat them as one city?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `4 2`, then `['Kochi', 'Pune']`. Common guess: the set of typed names already has 2.

```python
typed_cities = ["Pune", "pune ", "PUNE", "Kochi"]
cleaned = []
for name in typed_cities:
    cleaned.append(name.strip().title())
print(len(set(typed_cities)), len(set(cleaned)))
print(sorted(set(cleaned)))
```

**Output**

```
4 2
['Kochi', 'Pune']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Four typed names.
- **Lines 2 to 4** A loop cleans each name and appends it to a new list.
- **Line 5** The typed names are all different strings. After cleaning, only two differ.
- **Line 6** Shows the two cities.

> <font color='green'>**Result**</font> A set removes values that are exactly equal, so clean the text first.

> <font color='#b45309'>**Common mistake**</font> Writing `{}` for an empty set. `{}` is an empty dictionary. Write `set()` for an empty set.

### <font color='purple'>Quiz 3</font>

**Question:** What does this code print?

```python
codes = [5, 2, 5, 9, 2]
print(len(set(codes)), len(codes))
```

**Options:**
- A) `5 5`
- B) `3 3`
- C) `2 5`
- D) `3 5`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: a set keeps each value once, so its size is not 5.
- **B)** Wrong: building a set does not change the list, so `codes` still has 5 items.
- **C)** Wrong: 2 counts only the values that repeat (5 and 2). The 9 is also kept.
- **D)** Correct: the set holds 2, 5 and 9, and the list still has five items.

---

## <font color='blue'>Topic 4: Read the Courier Reply</font> `25 min`

> <font color='purple'>**The courier system does not send a Python dictionary. It sends text. How do we turn that text into values we can use?**</font>

**JSON** is a text format that many systems use to send data. It looks much like a dictionary, but it is only a string until we **parse** it, which means read it and build Python values from it. `json.loads` does this for a string.

### <font color='green'>Example: parsing the reply for PD1002</font>

> <font color='purple'>**What type is the reply before and after parsing?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: str, then dict, then `PD1002 2.5`. Three quotes let one string run over several lines.

```python
import json

reply = """{"parcel_id": "PD1002", "city": "Pune", "status": "At Hub",
"weight_kg": 2.5, "attempts": 0, "cod": true, "delivered_on": null,
"hubs": ["Surat", "Nagpur", "Nagpur", "Pune"],
"receiver": {"name": "Meera", "area": "Block C"}}"""
data = json.loads(reply)
print(type(reply), type(data))
print(data["parcel_id"], data["weight_kg"])
```

**Output**

```
<class 'str'> <class 'dict'>
PD1002 2.5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `import json` brings in Python's built-in JSON tool.
- **Lines 3 to 6** The reply as one long string, between three quotes. `cod` means cash on delivery.
- **Line 7** `json.loads` (load from a string) builds a dictionary from the text.
- **Line 8** The reply is a `str`; the parsed result is a `dict`.
- **Line 9** Once parsed, we read values by key as in Topic 1.

> <font color='green'>**Result**</font> A JSON object in text becomes a Python dictionary.

### <font color='green'>Extending it: the type of each value</font>

> <font color='purple'>**What Python type does each JSON value become?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Give learners 30 seconds to respond in chat: name the type of `cod` and of `delivered_on`. Expected: bool and NoneType.

```python
for key in ["parcel_id", "weight_kg", "attempts", "cod"]:
    print(key, data[key], type(data[key]))
for key in ["delivered_on", "hubs", "receiver"]:
    print(key, type(data[key]))
```

**Output**

```
parcel_id PD1002 <class 'str'>
weight_kg 2.5 <class 'float'>
attempts 0 <class 'int'>
cod True <class 'bool'>
delivered_on <class 'NoneType'>
hubs <class 'list'>
receiver <class 'dict'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1 and 2** Print the key, its value and its type for four simple values.
- **Lines 3 and 4** Print the key and type for the other three.

| In the JSON text | In Python | Seen in the reply |
|:--|:--|:--|
| text in double quotes | `str` | `"PD1002"` |
| number with no decimal point and no `e` | `int` | `0` |
| number with a decimal point or an `e` (such as `1e3`) | `float` | `2.5` |
| `true` or `false` | `bool`, written `True` or `False` | `true` |
| `null` | `None`, of type `NoneType` | `null` |
| array `[ ]` | `list` | `hubs` |
| object `{ }` | `dict` | `receiver` |

> <font color='green'>**Result**</font> The way a value is written in the JSON text decides its Python type.

### <font color='green'>Extending it: null becomes None</font>

> <font color='purple'>**`delivered_on` is `null`. What do `get` and a comparison give?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `None`, `True`, `None`, `Not yet`. Common guess for the third line: `Not yet`.

```python
print(data["delivered_on"])
print(data["delivered_on"] is None)
print(data.get("delivered_on", "Not yet"))
print(data.get("signature", "Not yet"))
```

**Output**

```
None
True
None
Not yet
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `null` became `None`, which means there is no value.
- **Line 2** `is None` tests whether a value is `None`. Python's style guide uses `is`, not `==`, for this test.
- **Line 3** The key exists, and its stored value is `None`, so `get` gives `None` and ignores the fallback.
- **Line 4** The key `"signature"` does not exist, so the fallback is used.

> <font color='green'>**Result**</font> A missing key and a key holding `None` are different. A fallback covers only the missing key.

<p align="center"><img src="images/04_delivered_on.png" alt="Bar chart of delivered_on across 120 parcels: 63 hold a date as text and 57 hold null, which parses to None" width="900"></p>

> <font color='#b45309'>**Common mistake**</font> Testing `data["delivered_on"] == "null"`. That compares with a four-letter string, so it is `False`. Test with `is None`.

### <font color='green'>Extending it: quotes make it text</font>

> <font color='purple'>**Another system sends `"2.5"` and `"false"` in quotes. Are they a number and a bool?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: str, `3.5`, then `False`. The quoted word is text, so it is not equal to the bool `False`.

```python
slip = json.loads('{"weight_kg": "2.5", "cod": "false"}')
print(type(slip["weight_kg"]))
print(float(slip["weight_kg"]) + 1)
print(slip["cod"] == False)
```

**Output**

```
<class 'str'>
3.5
False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Parses a short JSON string. Single quotes around it let us use double quotes inside.
- **Line 2** The quoted number stayed a string.
- **Line 3** `float` converts it, so we can add to it.
- **Line 4** The string `"false"` is not the bool `False`.

> <font color='green'>**Result**</font> Anything in double quotes is a string, even if it looks like a number or a bool.

### <font color='green'>Extending it: values inside values</font>

> <font color='purple'>**How do we read the receiver's name, the last hub and the different hubs?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `Meera`, `Pune`, then three hubs. Read line 1 from left to right: first the key `receiver`, then the key `name`.

```python
print(data["receiver"]["name"])
print(data["hubs"][-1])
print(sorted(set(data["hubs"])))
```

**Output**

```
Meera
Pune
['Nagpur', 'Pune', 'Surat']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `data["receiver"]` is a dictionary, so a second key reads inside it.
- **Line 2** `data["hubs"]` is a list, so `-1` gives its last item.
- **Line 3** A set removes the repeat (Topic 3), and `sorted` orders the hubs.

> <font color='green'>**Result**</font> After parsing, the reply is made of dictionaries and lists, and you read it with keys and indexes.

### <font color='purple'>Quiz 4</font>

**Question:** After the line below, what are the types of `record["code"]`, `record["paid"]` and `record["note"]`?

```python
record = json.loads('{"code": "007", "paid": true, "note": null}')
```

**Options:**
- A) `str`, `bool`, `NoneType`
- B) `int`, `bool`, `NoneType`
- C) `str`, `str`, `NoneType`
- D) `str`, `bool`, `str`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: a quoted value is `str`, `true` is `bool`, and `null` is `None`, of type `NoneType`.
- **B)** Wrong: `"007"` is in quotes, so it stays a string even though it has only digits.
- **C)** Wrong: `true` has no quotes, so it becomes the bool `True`.
- **D)** Wrong: `null` has no quotes, so it is not the string `"null"`.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: Meera's parcel was at the Pune hub, but she was told it was delivered. We now answer her again, using each topic once.

> <font color='purple'>**1. How do the details of one parcel stay together?**</font>

The reply is parsed into a dictionary (Topic 4), where each value sits under its own key (Topic 1). No second list has to stay in step with it.

> <font color='purple'>**2. What is the true answer for PD1002, without any risk of a `KeyError`?**</font>

```python
def answer(text):
    info = json.loads(text)
    landmark = info.get("landmark", "No landmark given")
    if info["delivered_on"] is None:
        return info["status"], landmark
    return "Delivered", landmark

state, landmark = answer(reply)
print(state, "|", landmark)
```

**Output**

```
At Hub | No landmark given
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Parses the JSON text into a dictionary (Topic 4).
- **Line 3** `get` supplies a fallback for the missing landmark (Topic 2).
- **Lines 4 to 6** `null` became `None`, so an undelivered parcel reports its status.
- **Lines 8 and 9** The function returns a tuple, and we unpack it (Topic 3).

> <font color='purple'>**3. Is her city served, and which hubs did the parcel pass?**</font>

```python
print(data["city"] in serviceable)
print(sorted(set(data["hubs"])))
```

**Output**

```
True
['Nagpur', 'Pune', 'Surat']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `in` tests the city against the list of cities served (Topic 2).
- **Line 2** A set drops the repeated Nagpur scan (Topic 3).

<p align="center"><img src="images/05_wrong_answers.png" alt="Bar chart for 120 parcels. After sorting only the status list, 82 ids sit next to a wrong status. With statuses stored under ids in a dictionary, 0 do" width="900"></p>

### <font color='green'>Outcome</font>

| | Two lists matched by position | Dictionary from the reply |
|:--|:-:|:-:|
| Answer for PD1002 | Delivered (wrong) | At Hub |
| Parcels with a wrong status after the statuses are sorted (out of 120) | 82 | 0 |

> <font color='green'>**Therefore,**</font> store each parcel's details under keys, so that no sort can move a status to another parcel. Use `get` or `in` where a detail may be missing, a set where repeats do not matter, and remember that a JSON `null` arrives as `None`.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: `null` becomes `None`, not the text `'null'` and not `0`. Compare it with learners' votes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Dictionary of key-value pairs | `{key: value}` stores pairs; `d[key]` reads one, and a missing key raises `KeyError` |
| get with a fallback | `d.get(key, fallback)` gives the fallback only when the key is missing, and adds nothing |
| Membership test with in | On a dictionary `in` checks keys; on a list it checks items |
| Tuple and unpacking | A tuple is a fixed group; `a, b = pair` names each value |
| Set to remove duplicates | `set(a_list)` keeps each value once and has no positions; `sorted` gives a list back |
| JSON values and Python types | object to `dict`, array to `list`, string to `str`, number to `int` or `float`, `true`/`false` to `bool`, `null` to `None` |
| **Practical value** | You can read a reply from another system and answer from it without mixing up records or stopping on a missing detail |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
