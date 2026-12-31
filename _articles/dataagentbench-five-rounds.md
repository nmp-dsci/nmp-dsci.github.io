---
title: "44.0% → 90.4% Pass@1 in five rounds, scoring the SQL as well as the answer"
short: "Five rounds, scoring the SQL"
track: evals
order: 3
date: 2026-12-31
updated: 2026-12-31
projects: [dataagentbench]
repos: [DataAgentBench]
dek: >-
  A rebuilt scorer, 49 hand-written golden statements and an optimiser that writes one prompt per
  dataset under four leak guards took a SQL agent from 44.0% to 90.4% in five days, in-sample.
tldr:
  - q: "What was optimised?"
    a: "The SQL statement, not the answer. Golden statements for 49 of 54 questions show where the agent's query leaves the right one."
  - q: "What moved it most?"
    a: "The model switches: Sonnet +16.6 points, Opus +10.4. The five optimiser rounds added 13.4, 4.9 and 1.3 on their promotions."
  - q: "Is it on the board?"
    a: "No. One trial where the board runs five, tuned on the 54 questions it is scored on, and never submitted."
capabilities: [C10, C03, C07]
shows: "Building an evaluation you can trust for a SQL agent, then optimising against it without leaking the answers."
card: { stat: "90.4%", stat_label: "Pass@1 · 48 of 54 · in-sample, one trial, unsubmitted" }
numbers:
  - { value: "44.0% → 90.4%", n: "Pass@1, 12 datasets", source: "DataAgentBench/agents/promotions.jsonl", caveat: "in-sample, one trial" }
  - { value: "48 of 54", n: "answers", source: "DataAgentBench/agents/promotions.jsonl", caveat: "Pass@1 is a mean over datasets, not answers ÷ 54" }
  - { value: "14,480", n: "published answers", source: "DataAgentBench/README.md:18", caveat: "the board's own, rescored to two decimals" }
  - { value: "49 of 54", n: "golden statements", source: "DataAgentBench/data/golden/coverage.json", caveat: "36 exact, 8 differ but pass, 5 evidence" }
  - { value: "$13", n: "five rounds", source: "DataAgentBench/agents/promotions.jsonl", caveat: "$1.11 + $1.25 + $1.90 + $4.39 + $4.83" }
  - { value: "G1–G4", n: "leak guards", source: "DataAgentBench/AGENTS.md:204", caveat: "a reviewer, a gold-value search, two-error sections, no question named" }
media:
  hero:
    kind: image
    src: /assets/media/tiles/dataagentbench.webp
    ratio: "21:9"
    status: ready
    alt: "The DataAgentBench explorer: the agent's SQL beside the hand-written golden statement for the same question"
    label: "screenshot · local explorer"
caveats:
  - "In-sample: every version was tuned on the same 54 questions it is scored on, which is also true of the board's top entries."
  - "One trial against the board's five, and never submitted, so this is not a leaderboard position."
  - "v8 took the title under D46, which ranks Pass@1 through the leak gate; under the earlier most-SQL rule v6 kept it, 33 SQL to 31."
---

## Five rounds and two model switches took Pass@1 from 44.0% to 90.4%

<figure class="fig">
  <p class="fig-title">Figure · Pass@1 by version in build order, with the champion line</p>
  <div class="dia-frame">{% include diagrams/chart/dataagentbench-progression.svg %}</div>
  <figcaption><b>The model switches bought more than the rounds; the rounds made every miss a diff.</b> Source: <code>agents/promotions.jsonl</code>.</figcaption>
</figure>

<p class="insight">90.4% is the board's own number, a mean over 12 datasets, and it sits beside the trial count every time it appears.</p>

DataAgentBench asks 54 questions over 12 datasets with a gold answer each. The scorer was rebuilt
from the board's 14,480 published answers until it reproduced their Pass@1 to two decimals, so the
number here means what the board's means.

## A golden statement turns every miss into a readable diff

For 49 of the 54 questions a person wrote one SQL statement that answers it, ran it as the agent's
role and saved it: 36 match the gold exactly, 8 pass but differ, 5 are evidence goldens for
judgement questions.

The optimiser reads the golden diff and the step where the agent breaks, and
writes one note per dataset, never text for a single question.

| Round | Wrote | Answers · SQL | Verdict |
|---|---|---|---|
| 1 → v2 | dataset notes, on Sonnet · $1.11 | 24 → 30 · 13 → 18 | promoted |
| 2 → v3 | the seven-step playbook · $1.25 | 30 → 32 · 18 → 19 | beaten by v4, the same prompt on Sonnet |
| 3 → v6 | notes and sections, on Opus · $1.90 | 45 → 46 · 28 → 33 | promoted |
| 4 → v7 | every error of the 54, guards G1–G4 · $4.39 | 46 → 46 · 33 → 30 | held |
| 5 → v8 | the same, plus each question's history · $4.83 | 46 → 48 · 33 → 31 | promoted through the leak gate |

## Four guards stop the optimiser writing an answer into a prompt

<p class="insight">The optimiser may read the gold; nothing it writes may contain it, and a leak blocks the title before Pass@1 is read.</p>

An Opus reviewer reads every write, every gold value is searched for in the finished text, a
playbook section needs two errors that share it, and no text may name a question. The
[case study](/projects/dataagentbench/) has the agent, the loop and the scorecard in full.
