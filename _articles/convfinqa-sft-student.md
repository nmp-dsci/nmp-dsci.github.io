---
title: "Distilling a 4B student: one SFT round did the work, the second was noise"
short: "One SFT round did the work"
track: train
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: [convfinqa-agent]
repos: [ConvFinQA-agent]
dek: >-
  A Qwen3-4B student trained on its teacher's conversations went from 56.2% to 77.4% in one LoRA
  round for $3.40. A second round looked good on validation and failed to show on the gate split.
tldr:
  - q: "How much did one round buy?"
    a: "56.2% → 77.4% on the 349-question gate split: 91 questions fixed and 17 broken, for $3.40 of rented GPU."
  - q: "And the second round?"
    a: "+1.15 points, 16 fixed and 12 broken, p 0.26. Validation said yes at p 0.045; the gate split said noise, so it is not claimed."
  - q: "How close is it to the teacher?"
    a: "The student reads 81.4%; its teacher, DeepSeek Flash, reads 87.7% on the same 349 questions."
capabilities: [C04, C02, C09]
shows: "A whole fine-tune, from data to training to scoring, and stopping when the gain is noise."
card: { stat: "+21.2 pp", stat_label: "one LoRA round · 56.2% → 77.4% · $3.40" }
numbers:
  - { value: "334 of 552", n: "teacher rows kept", source: "ConvFinQA-agent/evaluation/sft/v1/stats.json:18", caveat: "218 dropped; 199 of them for a wrong answer" }
  - { value: "56.2%", n: "196/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "the untrained Qwen3-4B" }
  - { value: "77.4%", n: "270/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "round one, epoch 2" }
  - { value: "+21.2 pp", n: "91 fixed · 17 broken", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "one-sided p < 0.001" }
  - { value: "80.2%", n: "280/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "round one re-scored on the checked harness" }
  - { value: "81.4%", n: "284/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "round two: +1.15 pp, 16 fixed / 12 broken, p 0.258" }
  - { value: "+5.75 pp", n: "365 validation", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "round two on validation, p 0.045" }
  - { value: "87.7%", n: "306/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "the teacher, DeepSeek Flash" }
  - { value: "$3.40", n: "round one", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "Modal L4, 3 h 02 min" }
  - { value: "$6.19", n: "round two", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "Modal L4, 5 h 32 min" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "The student's training loss over three epochs beside its accuracy"
    brief: "The round-one loss curve over 63 steps, with the three checkpoints marked and each one's validation score beside it."
    spec: "≤ 200 KB AVIF · drawn from evaluation/fine_tuning.json, round sft1's loss and checkpoints"
caveats:
  - "The harness changed between the rounds; round two is read against round one re-scored on the checked harness (80.2%), not against 77.4%."
  - "One trial each, on the gate split that chose the teacher's prompt."
---

## One LoRA round lifted the student 21 points on the gate split

<figure class="fig">
  <p class="fig-title">Figure · the Qwen3-4B student by round, on the 349-question gate split</p>
  <div class="dia-frame">{% include diagrams/chart/a03-student.svg %}</div>
  <figcaption><b>Round one did the work; round two moved 1.15 points.</b> The amber rule marks the harness change. Source: <code>evaluation/fine_tuning.json</code>.</figcaption>
</figure>

<p class="insight">The untrained 4B got 196 of 349 right; one round later it got 270, at a cost of $3.40.</p>

The teacher was the champion prompt on DeepSeek Flash. Its 552 training conversations were
filtered to 334; 199 of the 218 drops had a wrong answer. The student is Qwen3-4B with a rank-16
LoRA adapter on every linear layer, trained for three epochs on one rented L4. Only epoch 2, the
best on validation, went to the gate split.

## Validation said the second round worked, and the gate split said noise

Round two trained on a larger set, 916 conversations against 334, for two epochs. On validation it read +5.75 points, 38 fixed
and 17 broken, p 0.045, just under the line. On the gate split it read +1.15 points, 16 fixed and
12 broken, p 0.26. The two disagree, and the second is the one that counts.

<p class="insight">A gain that shows on the split you selected on and vanishes on the next is not a gain.</p>

## The student closed most of the gap to its teacher, not all

| Model | Gate split | Out of 349 |
|---|---|---|
| Qwen3-4B, untrained | 56.2% | 196 |
| after round one | 77.4% | 270 |
| after round two, checked harness | 81.4% | 284 |
| the teacher, DeepSeek Flash | 87.7% | 306 |

The next rung trained on the student's own mistakes: [DPO on its own tries](/articles/convfinqa-dpo/).
The whole ladder, with the local 35B model, is [seven ways to move one benchmark](/articles/convfinqa-seven-ways/).
