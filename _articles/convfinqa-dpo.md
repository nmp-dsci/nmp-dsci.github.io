---
title: "DPO on the student's own tries: +6.3 points on validation for $12.83"
short: "DPO on its own tries"
track: train
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: [convfinqa-agent]
repos: [ConvFinQA-agent]
dek: >-
  The 4B student answered each question eight times; its right and wrong answers became 2,306
  preference pairs. One epoch of DPO moved validation from 76.4% to 82.7%, and there is no test number.
tldr:
  - q: "Where did the pairs come from?"
    a: "The student itself: eight tries per question, a right answer paired with a wrong one, at most four pairs a question, 2,306 in all."
  - q: "What did it buy?"
    a: "76.4% → 82.7% on 365 validation questions: 33 fixed, 10 broken, one-sided p 0.005, for one $12.83 GPU run."
  - q: "Why no test number?"
    a: "The test pass stopped after 31 of 349 questions. Thirty of those were right, which is not a result, so none is claimed."
capabilities: [C04, C02, C09]
shows: "Preference optimisation from a model's own outputs, reported only as far as the evidence goes."
card: { stat: "+6.3 pp", stat_label: "validation · 33 fixed, 10 broken · no test number" }
numbers:
  - { value: "2,306", n: "preference pairs", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "1,861 on program answers, 445 on number answers; 584 questions" }
  - { value: "76.4%", n: "279/365", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "the start: SFT round two" }
  - { value: "79.7%", n: "291/365", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "half an epoch, p 0.103" }
  - { value: "82.7%", n: "302/365", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "one epoch" }
  - { value: "+6.3 pp", n: "33 fixed · 10 broken", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "one-sided p 0.0053, CI 1.6 to 11.2 pp" }
  - { value: "62% → 73%", n: "100 held-out pairs", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "reward accuracy, step 36 → steps 72 and 144" }
  - { value: "$12.83", n: "one run", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "8 h 50 min, list price × wall time" }
  - { value: "31 of 349", n: "test questions scored", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "the test pass stopped" }
  - { value: "2,678", n: "v2 pairs", source: "ConvFinQA-agent/evaluation/fine_tuning.json:3395", caveat: "built, not trained" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "One preference pair, annotated: the student's right answer and its wrong one for the same turn"
    brief: "One real pair from dpo_v1_full, side by side: the same question, the chosen program and the rejected one, with the step where they part highlighted."
    spec: "≤ 200 KB AVIF · drawn from evaluation/dpo/v1/ · public repo, so the text may show"
caveats:
  - "Validation only. The test pass stopped after 31 of 349 questions, so this result has not met the gate split."
  - "Validation is where the checkpoints were chosen, so +6.3 points measures selection as well as learning."
---

## One epoch of DPO moved validation from 76.4% to 82.7%

<figure class="fig">
  <p class="fig-title">Figure · validation accuracy through one epoch of DPO, 365 questions</p>
  <div class="dia-frame">{% include diagrams/chart/a04-dpo.svg %}</div>
  <figcaption><b>Half an epoch was not significant; a full epoch was.</b> All three on the checked harness. Source: <code>evaluation/fine_tuning.json</code>.</figcaption>
</figure>

<p class="insight">The student fixed 33 questions and broke 10: p 0.005 on validation, and no test number to go with it.</p>

The pairs come from the model being trained, not from a stronger one. The SFT round-two student
answered each question eight times; where it got a question both right and wrong, one right answer
and one wrong one became a pair, at most four a question. That gave 2,306 pairs over 584
questions, 1,861 of them on questions answered with a program.

## The run trained one adapter against a frozen copy of itself

| Setting | Value |
|---|---|
| reference model | the start adapter, frozen |
| beta · learning rate | 0.1 · 2e-5, one epoch |
| adapter | LoRA r16, alpha 32, all linear layers |
| length · cost | 144 steps, 8 h 50 min, $12.83 |

On 100 held-out pairs the model preferred the right answer 62% of the time a quarter of the way in,
and 73% from half-way on.

## The test pass stopped at 31 questions, so no test number is claimed

<p class="insight">Thirty of 31 right reads well and proves nothing; a sample that small is not reported.</p>

A second dataset of 2,678 pairs is built and has not been trained. The rung before this one is
[the SFT student](/articles/convfinqa-sft-student/); the whole ladder is
[seven ways to move one benchmark](/articles/convfinqa-seven-ways/).
