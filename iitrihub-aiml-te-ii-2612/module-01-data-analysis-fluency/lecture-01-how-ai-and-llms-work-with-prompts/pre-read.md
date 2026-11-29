## <span style="color:#2F7DDE">How AI and LLMs Work with Prompts</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>How AI and LLMs Work with Prompts"]
  Q["<b>The Big Question</b><br/><i>How can a machine write a smooth reply and still get a fact wrong?</i>"]
  CV["<b>Course use case</b><br/>Ask a chat assistant to total 5 students' marks, then check its answer"]
  RL["<b>Real-world example</b><br/>A captain asks a phone assistant to write a Sunday cricket match message"]

  CUR ==> Q
  Q ==>|&nbsp;Used in the course&nbsp;| CV
  Q ==>|&nbsp;Seen in real life&nbsp;| RL

  classDef currSes fill:#ffe0b2,stroke:#ef6c00,color:#4e342e,stroke-width:3px
  classDef ask fill:#e3f2fd,stroke:#1565c0,color:#0d47a1,stroke-width:3px
  classDef val fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20

  class CUR currSes
  class Q ask
  class CV,RL val

  linkStyle default stroke-width:3px
```

---

### <span style="color:#2F7DDE">What You'll Learn</span>

Have you ever wondered how your phone suggests the next word while you invite friends to play?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Name**</span> the 4 parts of a clear request for a Sunday match message.
- <span style="color:#D9660B">**List**</span> the people who create and look after a writing assistant, with each person's job.
- <span style="color:#D9660B">**Describe**</span> how the assistant breaks your words into small pieces and builds a reply step by step.
- <span style="color:#D9660B">**Explain**</span> why a confident, smooth reply can announce the wrong match time.
- <span style="color:#D9660B">**Predict**</span> how turning one setting higher changes 3 replies to the same request.
- <span style="color:#D9660B">**Compare**</span> the reach of 3 labels used for software like your message writer.

> <span style="color:#2F7DDE">**Topics you will meet:**</span>
>
> - AI vs ML vs GenAI
> - Next-token prediction
> - Tokens context and temperature (why answers vary)
> - Hallucination
> - Four elements of a prompt
> - Roles and use cases across AI ML and GenAI
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Dev captains his street cricket team. On Friday morning, he asks a phone assistant to write the match invite. The reply appears in seconds and sounds cheerful. It also says the match starts at 9:00, but Dev never gave a time. He forwards it without checking. Two players read it and plan to arrive 2 hours late.

A <span style="color:#D9660B">**prompt**</span> means the message you type to ask a writing assistant for help.

In this course, you will ask assistants for help and check their answers.

> <span style="color:#2F7DDE">**Think about it:**</span> Why would an assistant state a start time that nobody told it?

---

### <span style="color:#2F7DDE">The Match Message Puzzle</span>

Here are Dev's notebook details.

| Detail | Dev's note |
|:------:|:----------:|
| Match day | Sunday |
| Start time | 7:00 in the morning |
| Place | Lakeside Park ground |
| Players needed | 11 |
| Reply deadline | Friday, 11:00 at night |

<span style="color:#D9660B">**What you want to happen:**</span>

- The message shows all 5 details correctly.
- It fits in 4 short lines on a phone screen.
- It sounds friendly and adds no made-up rules.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Does the assistant read a long name like "Chandrasekhar" as one piece or more?
> - If Dev gave the time 50 messages ago, will the assistant still use it?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Dev types only "write a match message". What must the assistant guess?**
Hint: Compare those 4 words with the 5 notebook rows.

**2. Dev sends the same request twice and gets two different openings. Is that a fault?**
Hint: Picture two friends wording the same invite.

**3. The reply adds "wear white shirts". How would you catch this before sending?**
Hint: Match each line of the reply against the table.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What must you tell an assistant so it does not need to guess?**</span>
>
> And which parts of its reply would you still check yourself?
