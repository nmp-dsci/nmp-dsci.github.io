---
title: "Fine-tuning a 4B policy agent: 6 → 17 of 40 telecom tasks, for about $7"
short: "A 4B telecom agent, fine-tuned"
track: train
order: 4
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [tau-telecom-sft, tau2-loop]
dek: >-
  A repeat, at small scale, of the SFT half of a public talk: a Qwen3-4B trained on 518 clean τ²
  telecom conversations solved 17 of 40 test tasks where the untrained model solved 6.
tldr:
  - q: "What was repeated?"
    a: "The SFT half of Kai Wei Tan's TMLS talk, which took Qwen3-30B from 0% to 75% pass^3 on telecom; here a 4B, on tau2-loop's split."
  - q: "What did it get?"
    a: "17 of 40 test tasks against 6 untrained: 13 fixed, 2 broken, sign test p 0.0037, one trial."
  - q: "How far from Claude?"
    a: "Claude's telecom v2 agent solves 24 of the same 40."
capabilities: [C04, C07, C09]
shows: "Fine-tuning for multi-turn tool use, and reproducing a published result before trusting it."
card: { stat: "6 → 17", stat_label: "of 40 telecom test tasks · one trial · about $7" }
numbers:
  - { value: "518 of 912", n: "conversations kept", source: "tau-telecom-sft/README.md:19", caveat: "all reward 1.0; every train task has 4–8" }
  - { value: "245 · 273", n: "rows from GLM-5 · Qwen3.5-397B", source: "tau-telecom-sft/data/sft/v1/card.md", caveat: "two published board files of 456 conversations each" }
  - { value: "0% → 75%", n: "pass^3, the talk", source: "tau-telecom-sft/README.md:4-5", caveat: "Qwen3-30B; not comparable to one trial of a 4B" }
  - { value: "6/40", n: "test tasks", source: "tau-telecom-sft/README.md:21", caveat: "the untrained Qwen3-4B-Instruct" }
  - { value: "17/40", n: "test tasks", source: "tau-telecom-sft/README.md:23", caveat: "13 fixed, 2 broke, sign test p 0.0037" }
  - { value: "24/40", n: "test tasks", source: "tau-telecom-sft/README.md:6", caveat: "Claude's telecom v2 agent" }
  - { value: "≈ $6.84", n: "training", source: "tau-telecom-sft/README.md:22", caveat: "one Modal L4, 6.1 h, plus ≈ $0.25 for two measured steps" }
  - { value: "8 → 33", n: "of 74 train tasks", source: "tau-telecom-sft/README.md:23", caveat: "in-sample" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "The 40 telecom test tasks as a grid, coloured by fixed, broken, still passing and still failing"
    brief: "A 40-cell grid of the test tasks: 13 fixed, 2 broken, 4 passing in both, 21 failing in both, each cell linking to its trajectory."
    spec: "≤ 150 KB AVIF · drawn from the R0 and R1 run folders · public repo"
caveats:
  - "One trial each; the talk reports pass^3, which needs three, so the numbers are not comparable to its 75%."
  - "The training conversations are the board's published GLM-5 and Qwen3.5-397B runs on the 74 train tasks; a leak test keeps the 40 test tasks out."
---

## The untrained 4B solved 6 telecom tasks, and the tuned one 17

<figure class="fig">
  <p class="fig-title">Figure · telecom test tasks solved out of 40, one trial each</p>
  <div class="dia-frame">{% include diagrams/chart/a09-telecom.svg %}</div>
  <figcaption><b>SFT nearly tripled the 4B; Claude's agent is still seven tasks ahead.</b> Source: <code>tau-telecom-sft/README.md</code>.</figcaption>
</figure>

<p class="insight">Thirteen tasks fixed and two broken is a sign-test p of 0.0037 on one trial: a real gain, measured once.</p>

## The data was 518 published conversations that the simulator scored perfect

The τ² board publishes its runs. Two open models' telecom files, GLM-5 and Qwen3.5-397B, held 912
conversations; only those the simulator scored 1.0 were kept, 518, between four and eight for every
train task. Loss falls only on the agent's turns; a smoke run on the Mac checked the mask on 11 of 11.

| Training | Value |
|---|---|
| model | Qwen3-4B-Instruct-2507 |
| adapter | LoRA r16 on all linear layers |
| run | 3 epochs, 99 steps, one Modal L4, 6.1 h |
| cost | ≈ $6.84, plus ≈ $0.25 for two measured steps |

## The talk's 75% is pass^3 on a 30B; this is one trial of a 4B

<p class="insight">Repeating a result small and cheap first says whether the method transfers before the bigger bill.</p>

The same student faces the same 40 test tasks as the Claude telecom agent, scored by the same
harness, so the gap of seven tasks is a like-for-like one. The next step the talk takes, RL on top
of SFT, is not built.
