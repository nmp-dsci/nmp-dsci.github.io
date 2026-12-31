---
title: "Tuning a retriever in 22 minutes, and declining a tune that missed its gate"
short: "Tuning a retriever, and declining one"
track: rag
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [finance-rag-sft, vidore-v3-loop]
dek: >-
  One embedding fine-tune lifted Recall@10 from 87.2% to 92.6% on a laptop, and its 64-dimension
  vectors beat the base model's 768. A second tune missed a gate set before it ran, so it never shipped.
tldr:
  - q: "What did the tune buy?"
    a: "Recall@10 87.2% → 92.6% on 693 test questions: 42 fixed, 4 broken, p 5.1e-9, in 22 minutes on an M1 Pro."
  - q: "Why does 64 dimensions matter?"
    a: "The tuned model at 64 dimensions beat the base at 768, p 0.027: a 12× smaller index that retrieves better."
  - q: "What was declined?"
    a: "A question-side tune on ViDoRe: the gate was +2 NDCG@10, set before any fit. It moved +0.003, so nothing was fitted or tested."
capabilities: [C08, C04, C09]
shows: "Retrieval fine-tuning with the gate set before the run, and the discipline to not ship a miss."
card: { stat: "92.6%", stat_label: "Recall@10 · from 87.2% · 22 minutes on a laptop" }
numbers:
  - { value: "87.2% → 92.6%", n: "693 test questions", source: "finance-rag-sft/README.md:17", caveat: "Recall@10, bge-base at 768 dimensions" }
  - { value: "42 fixed · 4 broken", n: "693", source: "finance-rag-sft/README.md:29", caveat: "exact McNemar p 5.1e-9" }
  - { value: "89.6%", n: "693", source: "finance-rag-sft/README.md:18", caveat: "tuned at 64 dimensions" }
  - { value: "35 fixed · 18 broken", n: "693", source: "finance-rag-sft/README.md:31", caveat: "tuned 64 against base 768, p 0.027" }
  - { value: "22 min", n: "training", source: "finance-rag-sft/README.md:35", caveat: "M1 Pro (MPS); checkpoint chosen on validation" }
  - { value: "12×", n: "smaller index", source: "finance-rag-sft/README.md:34", caveat: "64 dimensions against 768" }
  - { value: "0.748 vs 0.768", n: "nDCG@10", source: "finance-rag-sft/README.md:39", caveat: "the harness check against the published setup; 20 seeds span 0.728–0.773" }
  - { value: "72.9 vs 72.3", n: "309 questions", source: "vidore-v3-loop/.lavish/s02_ui-walkthrough.html", caveat: "the visual index against the board's EVIE entry" }
  - { value: "+0.003", n: "141 held-out questions", source: "vidore-v3-loop/README.md:83", caveat: "against a +2 gate; interval −0.008 to +0.015" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "Recall@10 against vector dimensions, base and tuned, from 64 to 768"
    brief: "A small-multiples curve: Recall@10 by dimension for the base and the tuned model, the tuned 64 sitting above the base 768."
    spec: "≤ 150 KB AVIF · from finance-rag-sft's result table · public repo"
caveats:
  - "One test pass each; the checkpoint was chosen on the validation split."
  - "The ViDoRe gate was decided by report folds on train; the test split was never run, by design."
---

## A 22-minute fine-tune lifted Recall@10 from 87.2% to 92.6%

<figure class="fig">
  <p class="fig-title">Figure · Recall@10 on 693 test questions, by retriever</p>
  <div class="dia-frame">{% include diagrams/chart/a10-recall.svg %}</div>
  <figcaption><b>The tuned 64-dimension index beats the base model at full size.</b> Paired over the same 693 questions. Source: <code>finance-rag-sft/README.md</code>.</figcaption>
</figure>

<p class="insight">A 12× smaller index that retrieves better: 35 questions fixed, 18 broken against the base at 768, p 0.027.</p>

The task is financial question answering over 6,757 passages; a hit is the golden passage in the
top 10. The base model is bge-base, tuned with a Matryoshka loss so the first 64 dimensions carry
most of the signal. Before trusting the harness it was checked against the published setup:
0.748 nDCG@10 against a published 0.768, inside the 0.728–0.773 spread of 20 split seeds.

## The second tune had to clear +2 points, and moved 0.003

ViDoRe v3 is visual retrieval over document pages. The pipeline first reproduced the board's
EVIE entry, 72.9 NDCG@10 against a published 72.3 on the 309 English questions of its finance
set. Then a question-side
fine-tune was allowed one condition: +2 NDCG@10 with a paired interval above zero, decided on
report folds of the train split before any fit.

| ViDoRe question-side tune | Value |
|---|---|
| the gate, set first | +2 NDCG@10, interval above 0 |
| best setting on 141 held-out questions | +0.003, from −0.008 to +0.015 |
| encoder fitted · test run | no · no |

<p class="insight">A gate written before the run is the only kind that can say no to a result you wanted.</p>
