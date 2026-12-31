---
title: "Seven ways to move one benchmark, and a local 35B model now ties the champion"
track: evals
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: [convfinqa-agent]
repos: [ConvFinQA-agent, nmp-ai-gateway]
dek: >-
  Prompt search, a significance gate, one Agent SDK session, cheaper models, a fine-tuned 4B
  student and a local 35B model, each scored against gold on the same questions, each with its cost.
tldr:
  - q: "What moved it most?"
    a: "Architecture. Four agents became one Claude session: 81.7% → 90.5% on the same 349 questions, 38 fixed and 7 broken, p 0.0003."
  - q: "Does it need a frontier model?"
    a: "No. Qwen4 35B on a 32 GB Mac ran the champion prompt unchanged and scored 90.8%, one question more, for $0 instead of $11.83 a pass."
  - q: "What's the catch?"
    a: "Two denominators. The first two rows use all 770 questions; the rest use the 349-question gate split that chose the champion, so they measure selection, not a fresh holdout."
capabilities: [C10, C09, C03, C13]
feature: true
card: { stat: "90.8%", stat_label: "317 of 349 · a local 35B model, one more than the champion", chart: diagrams/chart/a01-ladder.svg }
shows: "Framing an evaluation so every change has a number, a denominator and a price, and saying which comparisons are paired."
numbers:
  - { value: "73.0%", n: "562/770", source: "ConvFinQA-agent/evaluation/registry.json", caveat: "all 770 questions" }
  - { value: "77.1%", n: "594/770", source: "ConvFinQA-agent/README.md", caveat: "all 770 questions" }
  - { value: "81.7%", n: "285/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "promoted at p 0.040 (README.md:284)" }
  - { value: "56.2%", n: "196/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "the untrained Qwen3-4B student" }
  - { value: "81.4%", n: "284/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "Qwen3-4B after two SFT rounds" }
  - { value: "87.4%", n: "305/349", source: "ConvFinQA-agent/evaluation/fine_tuning.json", caveat: "Haiku 5.5, falls short of Sonnet 5" }
  - { value: "87.7%", n: "306/349", source: "nmp-ai-gateway/README.md:642", caveat: "DeepSeek Flash, effort high" }
  - { value: "90.5%", n: "316/349", source: "ConvFinQA-agent/README.md:314", caveat: "the champion: one Sonnet 5 session" }
  - { value: "90.8%", n: "317/349", source: "nmp-ai-gateway/README.md:641", caveat: "one run; one question more is not significant" }
  - { value: "+8.88 pp", n: "38 fixed · 7 broken", source: "ConvFinQA-agent/evaluation/story.json", caveat: "one-sided cluster-corrected McNemar p 0.0003" }
  - { value: "$11.83", n: "one pass of 349", source: "ConvFinQA-agent/AGENTS.md:564", caveat: "session cost, after a 2.2–2.6× overcount was fixed" }
  - { value: "$0.22", n: "one pass of 349", source: "nmp-ai-gateway/README.md:642", caveat: "4 min 22 s at concurrency 8" }
  - { value: "$0", n: "one pass of 349", source: "nmp-ai-gateway/README.md:641", caveat: "about 23 W, 4 h 05 min at concurrency 1" }
  - { value: "12 vs 1", n: "349", source: "nmp-ai-gateway/README.md:646", caveat: "Qwen4 against DeepSeek Flash, McNemar p ≈ 0.003" }
media:
  hero:
    kind: loop
    ratio: "21:9"
    status: placeholder
    alt: "The ConvFinQA accuracy ladder building bar by bar"
    brief: "The ladder below, animated: bars grow in run order, the amber rule drops in where 770 questions become 349, then the two top bars light up."
    spec: "8–10 s muted loop · ≤ 2 MB MP4 + WebM · poster AVIF ≤ 120 KB · Remotion from scripts/make_charts.py's a01 spec"
    fallback: /assets/media/a01/trace.webp
    fallback_alt: "The v4 four-agent pipeline traced in MLflow: one filing's conversation, each turn passing through the triage, retriever and preprocess agents"
    fallback_label: "screenshot · MLflow trace"
caveats:
  - "The 349-question gate split has steered every promotion decision, so a score on it measures selection; the sealed holdout has been opened 0 times."
  - "Model and architecture moved together in the 81.7% → 90.5% step; swapping Sonnet 5 for Haiku 5.5 alone cost 3.1 points."
  - "The local and Flash runs are single runs. The local result is one question from the champion, which is not a significant difference."
---

## Two models share the top of the ladder, one question apart

<figure class="fig">
  <p class="fig-title">Figure · ConvFinQA accuracy by approach, scored against gold</p>
  <div class="dia-frame">{% include diagrams/chart/a01-ladder.svg %}</div>
  <figcaption><b>Read the bars, not the gaps above the amber rule.</b> The first two rows ran on all 770 questions; every row below ran on the same 349, so only those compare. Sources: <code>ConvFinQA-agent/evaluation/fine_tuning.json</code> and <code>nmp-ai-gateway/README.md</code>.</figcaption>
</figure>

<p class="insight">The local model ran the champion's prompt unchanged and got one more question right: 317 against 316, which is not a significant difference.</p>

ConvFinQA asks multi-step numerical questions about a company filing, across a conversation,
where "that" and "the change" point back at earlier turns. Seven different moves were tried on
it, and each one was scored against gold rather than judged by eye.

| Move | What changed | Result |
|---|---|---|
| Prompt search | GEPA over DSPy rewrote all four agents' prompts | 73.0% → 77.1% on 770 |
| A teacher loop | blamed one agent per failure, rewrote one prompt, kept it only past a significance gate | v8, 81.7%, p 0.040 |
| Architecture | v8's four prompts distilled into one Agent SDK session | 90.5%, +8.88 pp |
| A cheaper model | the same session prompt on Haiku 5.5 | 87.4% |
| An open runtime | the same prompt on DeepSeek Flash | 87.7% |
| Fine-tuning | a Qwen3-4B student trained on the teacher's conversations | 56.2% → 81.4% |
| Local inference | Qwen4 35B, 3-bit, on a 32 GB Mac | 90.8% |

## The largest single step was architecture: one session beat four agents by 8.9 points

The gate compared sdk_v1 with v8 on the same 349 questions: 38 questions fixed, 7 broken,
+8.88 points, one-sided cluster-corrected McNemar p 0.0003. The gain sat almost entirely in
program turns, the multi-step arithmetic; number turns did not move.

<p class="insight">Model and architecture changed together in that step, so the honest claim is about the pair; the Haiku swap shows the model alone is worth about three points.</p>

## A pass over the gate split costs $11.83, 22 cents or nothing

<figure class="fig">
  <p class="fig-title">Figure · cost of one pass over the 349 questions, by runtime</p>
  <div class="dia-frame">{% include diagrams/chart/a01-cost.svg %}</div>
  <figcaption><b>The cheapest pass is also the most accurate, and the slowest.</b> The Mac ran one request at a time for 4 h 05 min to keep the system prompt cached. Sources: <code>ConvFinQA-agent/AGENTS.md:564</code>, <code>nmp-ai-gateway/README.md:641–642</code>.</figcaption>
</figure>

<p class="insight">Against DeepSeek Flash on the same prompt, the local model got 12 questions right that Flash missed and lost 1 (McNemar p ≈ 0.003).</p>

{% include media.html kind="image" status="placeholder" ratio="16:10" label="screenshot"
   title="Figure · the gateway playground running the champion prompt locally"
   brief="nmp-ai-gateway's playground answering a ConvFinQA question with Qwen4 35B: the tool calls, the capacity bar near 16 GiB, the tokens-per-second readout."
   spec="≤ 250 KB AVIF or WebP · Playwright capture at 1440 × 900 · private repo, so the UI only, no code" %}

The deeper write-ups sit on the case study: [how v8 was promoted](/projects/convfinqa-agent/eval-loop/)
and [how the runtime was tested](/projects/convfinqa-agent/sdk-vs-llm/). The training rungs have
their own articles: [the SFT student](/articles/convfinqa-sft-student/) and
[DPO on its own tries](/articles/convfinqa-dpo/).
