---
title: "A better number is not a promotion: two of nine challengers passed the gate"
short: "Two of nine passed the gate"
track: evals
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: [convfinqa-agent]
repos: [ConvFinQA-agent]
dek: >-
  Prompt search found gains, and a teacher loop proposed nine more. A one-sided paired test on the
  same 349 questions decided which ones shipped, and it refused seven.
tldr:
  - q: "What did the gate refuse?"
    a: "Seven of nine challengers: v6, v7, v9, v10, v11, v12 and sdk_v2. Only v8 and sdk_v1 were promoted."
  - q: "Why a paired test?"
    a: "Two versions answer the same questions, so the gate counts questions fixed and broken, clustered by conversation, instead of comparing two averages."
  - q: "What did it cost to get wrong?"
    a: "Three earlier champions, v3_1, v4 and v5, were promoted on intervals that contained zero, and were rolled back to v2 on 3 Sep 2026."
capabilities: [C03, C09, C06]
shows: "Optimising prompts behind a statistical gate, and telling a gain from noise before it ships."
card: { stat: "2 of 9", stat_label: "challengers promoted · seven refused" }
numbers:
  - { value: "73.0% → 77.1%", n: "770 questions", source: "ConvFinQA-agent/README.md:22", caveat: "GEPA saw 120 of the 200 conversations" }
  - { value: "72.8% → 77.7%", n: "309 questions", source: "ConvFinQA-agent/README.md:26", caveat: "the conversations GEPA never trained on" }
  - { value: "7 of 9", n: "campaign verdicts", source: "ConvFinQA-agent/evaluation/diagnostics/evalloop/gates.jsonl", caveat: "the September campaigns; rejected: v6, v7, v9, v10, v11, v12, sdk_v2" }
  - { value: "81.7%", n: "349 questions", source: "ConvFinQA-agent/README.md:284", caveat: "v8 over v2: 34 fixed, 18 broken, p 0.040" }
  - { value: "+8.88 pp", n: "38 fixed · 7 broken", source: "ConvFinQA-agent/evaluation/story.json", caveat: "sdk_v1 over v8, p 0.0003" }
  - { value: "3", n: "champions rolled back", source: "ConvFinQA-agent/AGENTS.md:423", caveat: "v3_1, v4, v5, on 3 Sep 2026" }
media:
  hero:
    kind: loop
    ratio: "21:9"
    status: placeholder
    alt: "Nine verdicts arriving at the gate, seven turned back"
    brief: "The forest of nine verdicts, drawn one by one: each challenger's interval lands, the two that clear zero turn green, the seven that don't fade."
    spec: "8–10 s muted loop · ≤ 2 MB · poster ≤ 120 KB · Remotion from convfinqa-gates.svg's data"
caveats:
  - "Every verdict is on the 349-question gate split, which has chosen every champion since; the sealed holdout has been opened 0 times."
  - "A refused version can still be a better prompt: the gate says the evidence was too weak, not that the change was wrong."
  - "Two later gates, in October, were refused as well; the nine shown are the September campaigns."
---

## Nine challengers reached the gate, and seven were turned back

<figure class="fig">
  <p class="fig-title">Figure · nine gate verdicts, each challenger against its champion</p>
  <div class="dia-frame">{% include diagrams/chart/convfinqa-gates.svg %}</div>
  <figcaption><b>Only v8 and sdk_v1 cleared the gate.</b> Each row is one paired comparison on the same 349 questions. Source: <code>evaluation/diagnostics/evalloop/gates.jsonl</code>.</figcaption>
</figure>

<p class="insight">A loop earns its keep by what it refuses: seven of nine proposals looked like progress and were noise.</p>

The loop is simple to say. A teacher reads the failures, blames one of the four agents, rewrites
that one prompt, and the challenger runs on the same questions as the champion. The rule that
decides is the part that took three tries to get right.

## The rule counts questions fixed and broken, clustered by conversation

A promotion needs a net gain **and** a one-sided, cluster-corrected McNemar p under 0.05. One-sided,
because the gate only ever acts on improvements. Clustered, because four turns of one conversation
share a history and usually an error, so four fixed turns are one piece of evidence, not four.

| Verdict | Fixed | Broken | p | Result |
|---|---|---|---|---|
| v8 over v2 | 34 | 18 | 0.040 | promoted |
| sdk_v1 over v8 | 38 | 7 | 0.0003 | promoted |
| seven others | — | — | ≥ 0.05 | refused |

## Three champions were rolled back when the rule got stricter

Under the earlier rule, a per-agent metric was a second route to promotion. That is how v3_1, v4
and v5 shipped on evidence whose intervals contained zero. All three were rolled back to v2 on
3 Sep 2026, and promotion evidence now has to come from the gate split, never the train split.

<p class="insight">The cheapest fix in the whole project was deleting a route to promotion.</p>

Prompt search came first: a GEPA run over DSPy took the four-agent pipeline from 73.0% to 77.1% on
all 770 questions, and from 72.8% to 77.7% on the 309 it never trained on. The full loop is on the
[eval-loop deep page](/projects/convfinqa-agent/eval-loop/); the cross-system pattern is
[the eval loop practice](/practices/eval-loop/).
