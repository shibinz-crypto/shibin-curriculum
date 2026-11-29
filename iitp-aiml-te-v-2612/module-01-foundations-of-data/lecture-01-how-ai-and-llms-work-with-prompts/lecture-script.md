# <font color='#1d4ed8'>Lecture Script: How AI and LLMs Work with Prompts</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Name the system | Compare AI, machine learning and generative AI by what each term covers | 18 |
| 2 | See how a reply is built | Describe next-token prediction as the mechanism that produces an LLM response<br>Describe how a tokenizer splits text into subword tokens | 34 |
| 3 | See why replies vary and go wrong | Predict how raising temperature changes the variability of an output<br>Explain why a model can produce fluent text that is factually wrong | 30 |
| 4 | Write the prompt and name the team | State the four elements of a well-formed prompt: task, context, format and constraints<br>List the roles that build and run an AI product and what each does | 28 |
| — | Closing: Outcome & Summary | | 10 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: keep the comparison in Topic 1 and the roles list in Topic 4 quick. Spend the time on next-token prediction, temperature, wrong answers and prompts.
> Before class, ask learners to sign in to one free chat assistant: ChatGPT, Claude or Gemini. Nothing needs to be installed.

---

## <font color='blue'>Scenario</font>

A MakeMyTrip-style travel app is planning three smart features.

1. **A route finder.** A traveller asks to go from one town to another. Programmers have written the search rules that try the possible connections and pick the shortest journey.
2. **A cancellation predictor.** It studies past bookings and estimates which new bookings are likely to be cancelled.
3. **A help chat.** A traveller types a question in everyday words, and the app writes a reply.

> <font color="red">**🎯 Instructor Note**</font> MakeMyTrip is only the setting. Do not claim it has these features; every booking, price, policy and traveller reply in the story is invented for teaching.

---

## <font color='blue'>Problem Statement</font>

A traveller has paid Rs 6,400 for two hotel nights in Goa. Check-in is 20 hours away and her plan changes. She asks the help chat, "If I cancel now, do I get my money back?"

The reply, written for this story, is smooth and sure: **"Yes. Cancellation is free up to 12 hours before check-in."**

She cancels. The real policy of this booking says free cancellation ends **48 hours** before check-in, and after that one night is charged. She gets back Rs 3,200, not Rs 6,400. She has lost money and no longer trusts the app.

> <font color='purple'>**Why can a help chat sound so sure and still be wrong, and how should the team ask it for an answer a traveller can trust?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "When can you trust the reply? A) It sounds official B) It gives an exact number C) Only after checking it against the policy." Give learners 30 seconds to respond in chat. Reveal in the Closing.

---

## <font color='blue'>What We Will Use</font>

No coding and nothing to install. We look at real results captured from two small open tools, and learners try prompts in a free chat assistant.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | The three app features | compare what the terms AI, ML and GenAI cover |
| 2 | **GPT-2**, a small open model OpenAI released in 2019, and **o200k_base**, a tokenizer OpenAI publishes (used by its GPT-4o models) | show the model's next-token choices and how text is split |
| 3 | GPT-2 with a **temperature** setting, and ChatGPT, Claude or Gemini (free plans) | show why answers vary and how wrong answers appear |
| 4 | A four-part prompt in a chat assistant, and a team table | ask clearly, and know who checks what |

> <font color="red">**🎯 Instructor Note**</font> GPT-2 results are real but are not ChatGPT, Claude or Gemini results; GPT-2 is far weaker. `data/capture_outputs.py` saved them in `data/token_splits.csv`, `data/next_token_probs.csv` and `data/model_outputs.csv`.

---

## <font color='blue'>How: Walking Through the Travel Help Chat</font>

```mermaid
flowchart LR
    A["Topic 1<br>Name the system"] --> B["Topic 2<br>See how a reply is built"]
    B --> C["Topic 3<br>Why replies vary and go wrong"]
    C --> D["Topic 4<br>Write the prompt, name the team"]
    D --> E["Closing<br>An answer to trust"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Name the System</font> `18 min`

> <font color='purple'>**The app team calls all three features "AI". Is the help chat the same kind of thing as the route finder?**</font>

### <font color='green'>Example: place the three features</font>

> <font color='purple'>**Which features learn from data, and which one creates new content?**</font>

| Term | What the term covers | Where the behaviour comes from | Travel app feature |
|:--|:--|:--|:--|
| **Artificial intelligence (AI)** | The widest term: systems doing tasks that normally need human judgement, such as planning, recognising or deciding | Rules written by people, or patterns learned from data | Route finder, and also the two below |
| **Machine learning (ML)** | A part of AI: systems that learn patterns from data instead of having every rule written by hand | Past examples used to train a model | Cancellation predictor, and also the help chat |
| **Generative AI (GenAI)** | A part of ML: models that create new content such as text, images, audio or code | Patterns learned from very large collections of content | Help chat |

**Predict before running: What will happen?** Learners place each feature in the **smallest** circle that fits it.

> <font color="red">**🎯 Instructor Note**</font> Expected: route finder in AI, predictor in ML, help chat in GenAI. Common wrong guess: "all AI is machine learning".

<p align="center"><img src="images/01_ai_ml_genai.png" alt="Three nested boxes: generative AI sits inside machine learning, which sits inside artificial intelligence. Examples are a help chat, a cancellation predictor and a route finder with hand-written search rules." width="900"></p>

#### <font color='#c2410c'>Logic Explanation</font>

- **Route finder:** it does a planning task, but people wrote its search rules. It is AI without machine learning.
- **Cancellation predictor:** nobody writes the rule "this booking will be cancelled". The model learns it from past bookings, and its output is a prediction, such as a chance of cancellation.
- **Help chat:** it also learned from data, and its output is **new text**. That makes it generative AI. The kind of model that generates text like this is a **large language model (LLM)**.

> <font color='green'>**Result**</font> Every GenAI feature here is also ML and AI. The reverse is not true: the route finder is AI but not ML, and the predictor is ML but not GenAI.

### <font color='green'>Extending it: quick check on three more features</font>

> <font color='purple'>**What is the smallest term that fits each one?**</font> Give learners 30 seconds to respond in chat.

| | Feature | AI, ML or GenAI? |
|:-:|:--|:-:|
| (a) | Learns from past prices to estimate next week's hotel price | |
| (b) | Draws a new poster picture from the words "monsoon trip to Goa" | |
| (c) | Plays a board game by searching moves with hand-written rules | |

> <font color="red">**🎯 Instructor Note**</font> Answers: (a) ML, (b) GenAI, (c) AI. A single fixed check, such as "return date must not be before departure", is usually just called ordinary software.

> <font color='#b45309'>**Common mistake**</font> Using "AI" and "chat assistant" as the same thing. A chat assistant is one kind of AI product.

### <font color='purple'>Quiz 1</font>

**Question:** A route finder follows search rules written by programmers and never learns from data. Which description fits it best?

**Options:**
- A) Generative AI, because it produces a route
- B) Machine learning, because it handles many journeys
- C) AI, but not machine learning
- D) Not AI, because only systems that learn count as AI

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: choosing a route by fixed search rules is not a model creating new content.
- **B)** Wrong: handling many journeys is not learning; no pattern is learned from data.
- **C)** Correct: it does a planning task using rules people wrote, so it sits in AI and outside ML.
- **D)** Wrong: AI is wider than ML and includes rule-based search.

---

## <font color='blue'>Topic 2: See How a Reply Is Built</font> `34 min`

> <font color='purple'>**The help chat is an LLM that writes new text. When it writes "Yes. Cancellation is free...", where do those words come from?**</font>

An LLM has learned, from a very large amount of text, to answer one question again and again: **given the text so far, what is likely to come next?** The small piece it predicts is called a **token**: often a whole word, sometimes part of a word or a punctuation mark.

### <font color='green'>Example: the next token after five words</font>

> <font color='purple'>**What comes after "The flight to Goa was"?**</font>

**Predict before running: What will happen?** Learners type one guess for the next word. Give learners 30 seconds to respond in chat.

> <font color="red">**🎯 Instructor Note**</font> Expected top guess: "delayed" or "cancelled". Many learners expect one fixed answer; the model gives a probability to every token.

**Output** (real GPT-2 result; the leading space is part of the token)

```text
text so far: The flight to Goa was
' delayed'     0.1902
' a'           0.0782
' scheduled'   0.0489
' cancelled'   0.0316
' the'         0.0305
' an'          0.0233
```

#### <font color='#c2410c'>Logic Explanation</font>

- GPT-2 gives a probability to **each of the 50,257 tokens** it knows. All of them add up to 1.
- `' delayed'` is the most likely, yet its probability is only $0.1902$, about 19 in 100.
- The six shown add up to $0.4027$. The other $0.5973$ is shared among all the remaining tokens.
- The model has **not** looked up any flight. It rates which text is likely to follow.

> <font color='green'>**Result**</font> For the model, the next word is a set of probabilities, not a looked-up fact.

### <font color='green'>Extending it: repeat the prediction to build a reply</font>

> <font color='purple'>**One token is not a sentence. How does the reply grow?**</font>

Pick a token, add it to the text, and predict again. Here we always take the most likely token.

> <font color="red">**🎯 Instructor Note**</font> Show one row at a time and ask for a guess before each. Expected surprise: the text grows into a "fact" nobody supplied.

| Round | Text the model reads | Token chosen | Probability |
|:-:|:--|:-:|:-:|
| first | The flight to Goa was | `' delayed'` | 0.1902 |
| second | The flight to Goa was delayed | `' by'` | 0.3655 |
| third | The flight to Goa was delayed by | `' a'` | 0.0946 |
| fourth | The flight to Goa was delayed by a | `' few'` | 0.1042 |
| fifth | The flight to Goa was delayed by a few | `' hours'` | 0.5630 |
| sixth | The flight to Goa was delayed by a few hours | `','` | 0.1423 |

```mermaid
flowchart LR
    P["Text so far"] --> Q["Model gives every token a probability"]
    Q --> R["Pick one token"]
    R --> S["Add it to the text"]
    S --> P
    R --> T["Stop: end token or length limit"]
```

> <font color='green'>**Result**</font> An LLM response is produced **one token at a time**: predict, pick, add, repeat, until an end token is picked or a length limit is reached. "Delayed by a few hours" reads well, but no flight record was checked.

Chat assistants receive extra training so that they follow instructions and answer questions. Their replies are still generated by this token-by-token loop.

### <font color='green'>Extending it: change the earlier words</font>

> <font color='purple'>**What if the text starts with "Due to heavy rain,"?**</font> Poll: does `' delayed'` become more likely, less likely or stay the same?

> <font color="red">**🎯 Instructor Note**</font> Expected: more likely. It rises from about 0.19 to about 0.75.

**Output** (real GPT-2 result)

```text
text so far: Due to heavy rain, the flight to Goa was
' delayed'     0.7473
' cancelled'   0.0565
' canceled'    0.0326
' postponed'   0.0169
' diverted'    0.0132
' halted'      0.0105
```

<p align="center"><img src="images/02_next_token_context.png" alt="Two bar charts of GPT-2's six most likely next tokens. Without extra words, delayed has probability 0.1902. After Due to heavy rain, delayed has probability 0.7473." width="900"></p>

#### <font color='#c2410c'>Logic Explanation</font>

- The text the model reads while predicting is its **context**: your prompt, any earlier messages it is given, and the reply so far.
- Four added words changed the probabilities a lot. Better information in the context changes what is likely.
- A model reads a limited amount at once, called the **context window**, counted in tokens. For GPT-2 it is 1,024 tokens. Newer models accept far more, and the limit differs by model and plan.

> <font color='green'>**Result**</font> Same model, different context, different probabilities.

### <font color='green'>Extending it: how a tokenizer splits text</font>

> <font color='purple'>**Is one token always one word?**</font>

A **tokenizer** is the tool that cuts text into tokens before the model reads it, and gives each token an ID number. It has a fixed list of pieces, built from lots of text: frequent strings get their own token, and other words are made from smaller **subword** pieces.

**Predict before running: What will happen?** How many tokens are in `Visakhapatnam`?

> <font color="red">**🎯 Instructor Note**</font> Common wrong guess: 1, because it is one word. With o200k_base it is 4.

**Output** (real o200k_base result; `|` separates tokens)

```text
'Book my flight to Goa.'   Book| my| flight| to| Goa|.        6 tokens
'hotel'                    hotel                              1 token
'HOTEL'                    HOT|EL                             2 tokens
'unbelievably'             un|bel|ievably                     3 tokens
'rescheduling'             res|cheduling                      2 tokens
'Visakhapatnam'            Vis|akh|apat|nam                   4 tokens
'PNR 4821937560'           PN|R| |482|193|756|0               7 tokens
```

<p align="center"><img src="images/03_token_splits.png" alt="Token boxes from the o200k_base tokenizer: Book my flight to Goa. is 6 tokens, hotel is 1, HOTEL is 2, unbelievably is 3, rescheduling is 2, Visakhapatnam is 4 and PNR 4821937560 is 7." width="900"></p>

#### <font color='#c2410c'>Logic Explanation</font>

- A space usually travels **with** the word after it, so `' flight'` is one token.
- Capital letters matter: `hotel` is one token, `HOTEL` is two.
- Subword pieces need not be syllables or dictionary parts: `res|cheduling`.
- Long numbers are cut into chunks. Joining the tokens gives back the original text.

> <font color='green'>**Result**</font> Tokens are the units the model reads and predicts. Their count is not the word count or the letter count.

### <font color='green'>Extending it: a different tokenizer</font>

> <font color='purple'>**Do all models split text the same way?**</font> Give learners 30 seconds to respond in chat.

**Output** (real results for the same two texts)

```text
text                      o200k_base                 GPT-2 tokenizer
'Book my flight to Goa.'  6: ...| to| Goa|.          7: ...| to| Go|a|.
'unbelievably'            3: un|bel|ievably          4: un|bel|iev|ably
```

> <font color='green'>**Result**</font> No. Each model family uses its own tokenizer, so the same text can give a different split and count.

> <font color='#b45309'>**Common mistake**</font> Asking a chat assistant how it tokenizes a word and treating the reply as the tokenizer's output. The reply is generated text; only the tokenizer itself shows the real split.

### <font color='purple'>Quiz 2</font>

**Question:** How does an LLM produce a reply that is several sentences long?

**Options:**
- A) It finds a stored answer in a database and copies it
- B) It predicts probabilities for the next token, picks one, adds it to the text and repeats
- C) It writes the whole reply at once and then checks every fact
- D) It predicts exactly one dictionary word for each word in the question

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the basic mechanism generates text; it does not fetch a ready-made answer.
- **B)** Correct: the loop of predict, pick, add and repeat builds the whole reply.
- **C)** Wrong: the reply grows token by token, and the loop has no built-in fact check.
- **D)** Wrong: tokens can be parts of words, and reply length is not tied to question length.

---

## <font color='blue'>Topic 3: See Why Replies Vary and Go Wrong</font> `30 min`

> <font color='purple'>**We always took the most likely token. What happens when the model is allowed to pick other tokens too?**</font>

Many LLM tools **sample**: they pick a token at random according to the probabilities, so a token with probability 0.19 is picked about 19 times in 100. **Temperature** is a setting that reshapes those probabilities before the pick.

$$\boxed{p_i(T)=\frac{e^{z_i/T}}{\sum_j e^{z_j/T}}}$$

- $z_i$ is the model's raw score for token $i$, and $T>0$ is the temperature.
- The same result from probabilities taken at $T=1$: raise each to the power $1/T$, then divide by the new total.

### <font color='green'>Example: three tokens by hand</font>

> <font color='purple'>**Three tokens have probabilities 0.6, 0.3 and 0.1 at $T=1$. What happens at $T=0.5$ and at $T=2$?**</font> These three numbers are chosen for easy arithmetic; they are not model output.

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: low temperature favours the top token more; high temperature evens them out. Common wrong guess: temperature changes which token is first.

At $T=0.5$ the power is $2$: the squares are $0.36, 0.09, 0.01$, with total $0.46$.

$$\frac{0.36}{0.46}\approx0.783,\qquad\frac{0.09}{0.46}\approx0.196,\qquad\frac{0.01}{0.46}\approx0.022$$

At $T=2$ the power is $\tfrac12$: the square roots are about $0.775, 0.548, 0.316$, with total about $1.639$.

$$\frac{0.775}{1.639}\approx0.473,\qquad\frac{0.548}{1.639}\approx0.334,\qquad\frac{0.316}{1.639}\approx0.193$$

| Token | $T=0.5$ | $T=1$ | $T=2$ |
|:--|:-:|:-:|:-:|
| first | 0.783 | 0.600 | 0.473 |
| second | 0.196 | 0.300 | 0.334 |
| third | 0.022 | 0.100 | 0.193 |

#### <font color='#c2410c'>Logic Explanation</font>

- Raising temperature moves probability from the top token to the others. The order stays the same.
- More even probabilities mean sampled picks differ more often.

> <font color='green'>**Result**</font> Low temperature gives more repeatable picks; high temperature gives more varied picks.

### <font color='green'>Extending it: the same settings on GPT-2</font>

> <font color='purple'>**After "The flight to Goa was", how many different next tokens appear in 100 picks at temperature 0.5, 1.0 and 1.5?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask learners to predict which temperature gives the most different tokens. Expected: 1.5.

**Output** (real GPT-2 result, 100 picks at each temperature, fixed random seed 7)

```text
temperature   p(' delayed')   picks of ' delayed'   different tokens
0.5           0.7358          77 of 100             8
1.0           0.1902          18 of 100             62
1.5           0.0369           4 of 100             92
```

<p align="center"><img src="images/04_temperature.png" alt="GPT-2 next-token probabilities at temperature 0.5, 1.0 and 1.5. The token delayed falls from 0.74 to 0.19 to 0.04, while the share of all tokens outside the top six rises from 0.04 to 0.60 to 0.90." width="900"></p>

<p align="center"><img src="images/05_distinct_tokens.png" alt="Bar chart of different next tokens seen in 100 picks: 8 at temperature 0.5, 62 at temperature 1.0 and 92 at temperature 1.5." width="900"></p>

> <font color='green'>**Result**</font> Raising temperature raised the variety from 8 different tokens to 92.

### <font color='green'>Extending it: whole continuations</font>

> <font color='purple'>**What do six-token continuations look like?**</font> Poll: at which temperature will the three runs look most alike?

**Output** (real GPT-2 result; three of the four saved runs at each temperature; line ends trimmed)

```text
0.5 | The flight to Goa was delayed by two hours and was
0.5 | The flight to Goa was delayed by a few hours,
0.5 | The flight to Goa was delayed by two days.
1.0 | The flight to Goa was marred by delays and re
1.0 | The flight to Goa was cancelled in India due to a
1.0 | The flight to Goa was augmented by flight operations in the
1.5 | The flight to Goa was marred by weather contributing heavily
1.5 | The flight to Goa was augmented117 Ribni seed
1.5 | The flight to Goa was delayed through 90 seconds to opt
```

> <font color="red">**🎯 Instructor Note**</font> Expected: 0.5. Say clearly that all these "events" are generated text, not news.

#### <font color='#c2410c'>Logic Explanation</font>

- At 0.5 all three runs talk about a delay. At higher temperatures the wording spreads out, and some of it stops making sense.
- Low temperature does **not** make text true: "delayed by two days" is still unsupported.
- Near temperature 0, tools usually take the most likely token. A hosted service may still show small differences.

> <font color='green'>**Result**</font> Temperature controls variability, not accuracy.

### <font color='green'>Extending it: try it in a chat assistant</font>

> <font color='purple'>**Does the same prompt give the same reply twice?**</font>

```text
Write a one-line welcome message for travellers landing in Goa.
```

**Predict before running: What will happen?** Send it in two new chats and compare.

> <font color="red">**🎯 Instructor Note**</font> Do not promise a result: replies may differ a little or a lot. The chat screen may not show a temperature setting.

#### <font color='#c2410c'>Logic Explanation</font>

- Sampling is one reason replies differ.
- A different context is another: earlier messages, saved settings or search results that the app adds.
- The app may also be using a different model or version.

> <font color='green'>**Result**</font> Expect variation, and check each reply on its own.

### <font color='green'>Extending it: fluent but wrong</font>

> <font color='purple'>**If the sentence reads well, is it true?**</font> Each text below is the start of GPT-2's most likely continuation of typed words; "Zorvania Express" is a made-up name.

**Predict before running: What will happen?** Will the model say it does not know about Zorvania Express?

> <font color="red">**🎯 Instructor Note**</font> Common wrong guess: "it will say there is no such train". It states a fee instead.

**Output** (real GPT-2 results)

```text
1) The Taj Mahal was built in 1894 and was the first Taj Mahal in the world
2) The Gateway of India was built in 1868 and was the first of its kind
   in the world. It was built in the heart of the city
3) The cancellation fee for a Zorvania Express ticket is $50.
```

| Output | What is wrong |
|:-:|:--|
| 1 | The Taj Mahal was built in the 1600s, completed around 1653. |
| 2 | The Gateway of India, in Mumbai, was completed in 1924. |
| 3 | No source for any fee was given: the name is made up and so is the amount. |

#### <font color='#c2410c'>Logic Explanation</font>

- The model picks **likely-looking** text. The loop has no stage that checks whether it is true.
- For the Taj Mahal, the token `' 18'` had probability $0.1619$ and the correct start `' 16'` only $0.0167$.
- Training text can be missing, wrong or old, and exact details such as dates, fees and rules are easy to get wrong.
- Confident wording is learned from text too, so confidence is not evidence.

Such fluent text that is false or unsupported is called a **hallucination**. Today's chat assistants are far better than GPT-2 and may search the web, yet they can still hallucinate.

> <font color='green'>**Result**</font> The Rs 6,400 mistake fits this pattern: a likely-sounding rule appeared where the real policy was needed.

> <font color='#b45309'>**Common mistake**</font> Asking "Are you sure?" and trusting the second reply. It is generated the same way; check an official source.

### <font color='purple'>Quiz 3</font>

**Question:** A chat assistant states an exact cancellation fee for a bus company, although it was given no information about that company. What best explains how this can happen?

**Options:**
- A) An exact number proves the assistant read the company's current policy
- B) The temperature was low, so the fee must be correct
- C) The tokenizer split the company name into pieces, which always makes the fee false
- D) The model generates likely-sounding text, and the generation loop does not check that it is true

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: a model can generate exact-looking numbers with no source.
- **B)** Wrong: low temperature makes replies more repeatable, not more truthful.
- **C)** Wrong: splitting into subword tokens is normal and does not by itself make an answer false.
- **D)** Correct: likely text and true text are not always the same.

---

## <font color='blue'>Topic 4: Write the Prompt and Name the Team</font> `28 min`

> <font color='purple'>**The model continues from its context. What should we put there, so the traveller's answer rests on the real policy?**</font>

A **prompt** is the input we give the model. A well-formed prompt has four elements.

| Element | Question it answers | In the refund case |
|:--|:--|:--|
| **Task** | What must be done? | Answer the refund question |
| **Context** | What information does the model need? | The policy, the booking, the time left |
| **Format** | What should the reply look like? | Amount first, then two bullets |
| **Constraints** | What limits must it obey? | Use only the given facts, under 60 words |

Here "context" means the background you write in the prompt. It becomes part of the text the model reads, which also includes the rest of the chat.

### <font color='green'>Example: a loose question and a four-part prompt</font>

> <font color='purple'>**Which of these two prompts lets us check the answer?**</font> The policy and booking are invented for teaching.

**Prompt A**

```text
Can I get a refund on my hotel?
```

**Prompt B**

```text
Task: Answer the traveller's question: "If I cancel now, what do I get back?"
Context: Policy: free cancellation until 48 hours before check-in.
After that, one night is charged and the rest is refunded.
Booking: 2 nights at Rs 3,200 each, paid in full. Check-in is in 20 hours.
Reply format: First line the refund amount, then two short bullet points.
Constraints: Use only the facts above. Stay under 60 words.
If something is not stated, write "Not stated in the policy".
```

**Predict before running: What will happen?** Work out the correct refund by hand first, then send A and B in two new chats.

$$\text{Refund}=2\times3200-3200=\boxed{\text{Rs }3{,}200}$$

> <font color="red">**🎯 Instructor Note**</font> Do not promise a reply. Prompt A has no policy, so any rule it states about this booking is unsupported; asking for details is a good sign.

#### <font color='#c2410c'>Logic Explanation</font>

Check the reply to Prompt B with four questions:

| Element | Check |
|:--|:--|
| Task | Did it answer the refund question? |
| Context | Is the amount Rs 3,200, based on the 48-hour rule? |
| Format | Is the amount first, followed by two bullets? |
| Constraints | Is it under 60 words, with nothing added? |

> <font color='green'>**Result**</font> Prompt B puts the real policy in front of the model and gives us a list to check the reply against. It lowers the chance of a made-up rule but does not remove it.

### <font color='green'>Extending it: ask for something the policy does not say</font>

> <font color='purple'>**In Prompt B, change the question to "How many days will the refund take?" What should a good reply say?**</font> Give learners 30 seconds to respond in chat.

> <font color="red">**🎯 Instructor Note**</font> Expected: "Not stated in the policy". If a reply gives a number of days, point out that the number has no source here.

#### <font color='#c2410c'>Logic Explanation</font>

- The policy gives no refund time.
- The constraint gives the model an acceptable way to say so, instead of filling the gap.
- A person still checks, because a model can miss a constraint.

> <font color='green'>**Result**</font> Constraints handle the gaps; checking catches what slips through.

### <font color='green'>Extending it: who builds and runs the help chat?</font>

> <font color='purple'>**A good prompt is one part of a product. Who does the rest?**</font>

| Role | What the role does | In the travel app |
|:--|:--|:--|
| **Product manager** | Decides what problem to solve and what success means | Chooses which traveller questions the chat handles |
| **Domain expert** | Supplies and checks the subject knowledge | A support lead confirms the refund policy and reviews replies |
| **Data engineer** | Builds the pipelines that collect, clean and deliver data | Keeps booking and policy data current |
| **Data scientist** | Analyses data, builds and evaluates models | Builds and tests the cancellation predictor |
| **ML engineer** | Turns models into reliable software | Puts the predictor into the app |
| **AI application engineer** | Builds features around an LLM: prompts, supplying data, testing replies | Sends the right policy to the model with the question |
| **MLOps engineer** | Releases models and keeps them running and monitored | Watches errors, speed, cost and quality after launch |

Job titles and boundaries differ between companies, and in a small team one person may hold several roles.

> <font color='green'>**Result**</font> Building and running an AI product is team work: data, model, prompt, release and review each need an owner.

### <font color='green'>Extending it: quick check on roles</font>

> <font color='purple'>**Who acts first in each case?**</font> Give learners 30 seconds to respond in chat.

| | Case | Role |
|:-:|:--|:-:|
| (a) | Yesterday's policy change never reached the app's data | |
| (b) | Replies became very slow after the last release | |
| (c) | Someone must confirm what the refund rule really means | |

> <font color="red">**🎯 Instructor Note**</font> Answers: (a) data engineer, (b) MLOps engineer, (c) domain expert.

### <font color='purple'>Quiz 4</font>

**Question:** Which element is missing from this prompt?

```text
Write a reply to a traveller who asks about cancelling a hotel booking.
Policy: free cancellation until 48 hours before check-in, then one night is charged.
Give the reply as three bullet points.
```

**Options:**
- A) Constraints
- B) Task
- C) Context
- D) Format

**Correct Answer:** A

**Explanation:**
- **A)** Correct: no limit is set, such as length, using only the given policy, or what to say when a fact is missing.
- **B)** Wrong: the task is to write a reply about cancelling a booking.
- **C)** Wrong: the policy line is the context.
- **D)** Wrong: "three bullet points" is the format.

---

## <font color='blue'>Closing: Outcome & Summary</font> `10 min`

Return to the traveller who lost Rs 3,200 that she expected to get back.

> <font color='purple'>**1. What kind of system answered her?**</font>

A help chat that writes new text: **generative AI**, built on an LLM, which sits inside machine learning and AI.

> <font color='purple'>**2. How was the reply built?**</font>

The text in its context was split into **tokens**, and the reply was produced **one token at a time** by next-token prediction.

> <font color='purple'>**3. Why could it sound sure and be wrong?**</font>

The loop favours likely text and does not check truth. "Free up to 12 hours" reads like a normal policy. Sampling and temperature can change the wording from one run to the next, and a low temperature does not make a rule correct.

> <font color='purple'>**4. How should the team ask, and who checks?**</font>

Give the **task**, the real policy as **context**, a reply **format** and **constraints**. Then test and monitor the replies, with a domain expert confirming the policy.

### <font color='green'>Outcome</font>

| | Loose question | Four-part prompt with checking |
|:--|:--|:--|
| Real policy in the context | Not supplied by the prompt | Supplied |
| A way to say a fact is missing | Not asked for | "Not stated in the policy" |
| Reply shape | Left to the model | Amount first, two bullets |
| What we can check it against | Nothing in the prompt | Policy, booking and the four elements |
| Can it still be wrong? | Yes | Yes, but easier to catch |

> <font color='green'>**Therefore,**</font> the help chat can sound sure and be wrong because it generates likely text. The team should supply the real policy through a four-part prompt and still check the reply against that policy. This takes more effort than a loose question and gives a traveller a far better reason to trust the answer.

> <font color="red">**🎯 Instructor Note**</font> Reveal the poll: the answer is C, checking against the policy. Compare it with what learners chose.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Compare AI, machine learning and generative AI by what each term covers | AI is widest; ML learns from data; GenAI is ML that creates content. |
| Describe next-token prediction as the mechanism that produces an LLM response | Predict probabilities, pick a token, add it, repeat. |
| Describe how a tokenizer splits text into subword tokens | Text becomes words, word pieces and punctuation, and each tokenizer splits in its own way. |
| Predict how raising temperature changes the variability of an output | Higher temperature evens out probabilities, so outputs vary more. |
| Explain why a model can produce fluent text that is factually wrong | It generates likely text with no built-in truth check. |
| State the four elements of a well-formed prompt: task, context, format and constraints | Say what to do, what to use, how to reply and what limits apply. |
| List the roles that build and run an AI product and what each does | Product manager, domain expert, data engineer, data scientist, ML engineer, AI application engineer and MLOps engineer each own a part. |
| **Practical value** | Use the four elements the next time you ask a chat assistant for help, and verify any date, fee or rule before you act on it. |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
