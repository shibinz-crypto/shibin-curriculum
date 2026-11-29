"""Capture the tokenizer and small-model results used in lecture-script.md.

Needs: torch 2.2.2, transformers 4.49.0, tiktoken 0.14.0, numpy below 2.
Downloads the open GPT-2 model and the o200k_base tokenizer on first run.
Writes three CSV files next to this file.
"""
import csv
from collections import Counter
from pathlib import Path

import tiktoken
import torch
from transformers import GPT2LMHeadModel, GPT2TokenizerFast

HERE = Path(__file__).resolve().parent
gpt_tok = GPT2TokenizerFast.from_pretrained("gpt2")
model = GPT2LMHeadModel.from_pretrained("gpt2").eval()
o200k = tiktoken.get_encoding("o200k_base")


def save(name, header, rows):
    with open(HERE / name, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(header)
        w.writerows(rows)
    print(name, len(rows), "rows")


def next_probs(ids, temperature=1.0):
    with torch.no_grad():
        logits = model(ids).logits[0, -1]
    return torch.softmax(logits / temperature, -1)


def encode(text):
    return gpt_tok(text, return_tensors="pt").input_ids


# 1. Token splits from two real tokenizers
texts = ["Book my flight to Goa.", "The flight to Goa was", "hotel", " hotel", "HOTEL",
         "unbelievably", "rescheduling", "Visakhapatnam", "PNR 4821937560"]
rows = []
for text in texts:
    for name, ids, decode in (
        ("o200k_base", o200k.encode(text), o200k.decode),
        ("gpt2", gpt_tok.encode(text), gpt_tok.decode),
    ):
        for n, i in enumerate(ids, 1):
            rows.append([name, text, n, decode([i]), i])
save("token_splits.csv", ["tokenizer", "text", "position", "token", "token_id"], rows)

# 2. Next-token probabilities
rows = []
base = "The flight to Goa was"
runs = [("context", base, 1.0), ("context", "Due to heavy rain, the flight to Goa was", 1.0)]
runs += [("temperature", base, t) for t in (0.5, 1.0, 1.5)]
for q in ("The Taj Mahal was built in", "The Gateway of India was built in",
          "The cancellation fee for a Zorvania Express ticket is"):
    runs.append(("facts", q, 1.0))

for kind, prompt, t in runs:
    pr = next_probs(encode(prompt), t)
    values, ids = pr.topk(6)
    for rank, (v, i) in enumerate(zip(values, ids), 1):
        rows.append([kind, prompt, t, rank, gpt_tok.decode([int(i)]), f"{float(v):.4f}"])

# The loop: always take the most likely token, append it, predict again
ids = encode(base)
for step in range(1, 7):
    pr = next_probs(ids)
    values, top = pr.topk(3)
    for rank, (v, i) in enumerate(zip(values, top), 1):
        rows.append(["loop", gpt_tok.decode(ids[0]), 1.0, rank,
                     gpt_tok.decode([int(i)]), f"{float(v):.4f}"])
    ids = torch.cat([ids, top[:1].view(1, 1)], 1)
save("next_token_probs.csv", ["kind", "text_so_far", "temperature", "rank", "token", "probability"], rows)

# 3. Sampled and most-likely outputs
rows = []
ids = encode(base)
for t in (0.5, 1.0, 1.5):
    pr = next_probs(ids, t)
    gen = torch.Generator().manual_seed(7)
    draws = torch.multinomial(pr, 100, replacement=True, generator=gen)
    counts = Counter(gpt_tok.decode([int(i)]) for i in draws)
    rows.append(["100_next_tokens", base, t, 7, f"different={len(counts)}; "
                 + "; ".join(f"{k!r}={v}" for k, v in counts.most_common(3))])
for t in (0.5, 1.0, 1.5):
    for seed in (0, 1, 3, 4):  # seed 2 skipped: its text was unsuitable for class
        torch.manual_seed(seed)
        out = model.generate(ids, attention_mask=torch.ones_like(ids), max_new_tokens=6,
                             do_sample=True, temperature=t, top_k=0, top_p=1.0,
                             pad_token_id=50256)
        rows.append(["sampled", base, t, seed, gpt_tok.decode(out[0])])
for prompt, n in (("The Taj Mahal was built in", 12),
                  ("The Gateway of India was built in", 22),
                  ("The cancellation fee for a Zorvania Express ticket is", 3)):
    q = encode(prompt)
    out = model.generate(q, attention_mask=torch.ones_like(q), max_new_tokens=n,
                         do_sample=False, pad_token_id=50256)
    rows.append(["most_likely", prompt, "", "", gpt_tok.decode(out[0])])
save("model_outputs.csv", ["kind", "prompt", "temperature", "seed", "output"], rows)
print("context window", model.config.n_positions, "vocabulary", model.config.vocab_size)
