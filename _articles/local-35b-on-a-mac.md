---
title: "A 35B model on a 32 GB Mac matched the Claude champion: 317 against 316"
short: "A 35B model on a 32 GB Mac"
track: train
order: 3
date: 2026-12-31
updated: 2026-12-31
projects: [convfinqa-agent]
repos: [ConvFinQA-agent, nmp-ai-gateway]
dek: >-
  Qwen4 35B at 3 bits, served by Ollama on an M1 Pro, ran the champion prompt unchanged and scored
  90.8% on the gate split, for $0 and about 23 W. It took four hours.
tldr:
  - q: "Did it really match the champion?"
    a: "317 of 349 against Sonnet 5's 316. One question is not a significant difference, so the claim is a tie."
  - q: "What did it cost?"
    a: "$0 and about 23 W, against $11.83 a pass for Sonnet 5 and $0.22 for DeepSeek Flash."
  - q: "What's the catch?"
    a: "Time. One request at a time keeps the prompt cached, so a pass takes 4 h 05 min against Flash's 4 min 22 s."
capabilities: [C11, C10, C13]
shows: "Running, measuring and choosing models on the accuracy, cost and time trade-off."
card: { stat: "317 vs 316", stat_label: "local Qwen4 35B against the Claude champion · $0" }
numbers:
  - { value: "90.8%", n: "317/349", source: "nmp-ai-gateway/README.md:641", caveat: "4 h 05 min at concurrency 1, 0 errors" }
  - { value: "90.5%", n: "316/349", source: "ConvFinQA-agent/README.md:314", caveat: "sdk_v1 on Claude Sonnet 5" }
  - { value: "87.7%", n: "306/349", source: "nmp-ai-gateway/README.md:642", caveat: "DeepSeek Flash, 4 min 22 s at concurrency 8" }
  - { value: "12 vs 1", n: "349", source: "nmp-ai-gateway/README.md:646", caveat: "against Flash, McNemar p ≈ 0.003" }
  - { value: "$11.83", n: "one pass", source: "ConvFinQA-agent/AGENTS.md:564", caveat: "Sonnet 5" }
  - { value: "$0.22", n: "one pass", source: "nmp-ai-gateway/README.md:642", caveat: "DeepSeek Flash" }
  - { value: "17.7 GB", n: "in memory", source: "nmp-ai-gateway/README.md:9", caveat: "28.1 GB on disk, 3-bit" }
  - { value: "29.6 of 32 GB", n: "RAM peak", source: "nmp-ai-gateway/README.md:647", caveat: "with Chrome open; swap 11.3 GiB" }
  - { value: "30 tok/s", n: "short chat", source: "nmp-ai-gateway/README.md:54", caveat: "first word after 0.4 s, 20–21 W" }
  - { value: "1.5×", n: "11 questions", source: "nmp-ai-gateway/README.md:649", caveat: "thinking: 28 s against 19 s a question" }
  - { value: "56×", n: "faster", source: "nmp-ai-gateway/README.md:641", caveat: "Flash's 4 min 22 s against the Mac's 4 h 05 min" }
media:
  hero:
    kind: image
    src: /assets/media/art/gateway.webp
    ratio: "21:9"
    status: ready
    alt: "The local AI playground: memory, GPU, CPU and storage bars along the top, and the model list down the side"
    label: "screenshot · the gateway, on the Mac"
caveats:
  - "One run each, on the gate split that chose the champion's prompt."
  - "The Mac ran one request at a time to keep its prompt cache; at that pace a pass is four hours, so it suits overnight scoring, not a live service."
---

## A local 35B model and the Claude champion are one question apart

<figure class="fig">
  <p class="fig-title">Figure · cost of one pass over the 349 questions, by runtime</p>
  <div class="dia-frame">{% include diagrams/chart/a01-cost.svg %}</div>
  <figcaption><b>The most accurate pass was also the cheapest.</b> Sources: <code>nmp-ai-gateway/README.md:641–642</code>, <code>ConvFinQA-agent/AGENTS.md:564</code>.</figcaption>
</figure>

<p class="insight">Against DeepSeek Flash on the same prompt, the Mac got 12 questions right that Flash missed, and lost 1.</p>

The model is Qwen4 35B, a mixture of experts quantised to 3 bits, served by Ollama behind the local
gateway. It ran ConvFinQA's champion agent, sdk_v1 with its six calculator tools, the same agent the
Claude champion runs, and finished with no errors.

## The price of $0 a pass is four hours of wall time

<figure class="fig">
  <p class="fig-title">Figure · minutes for one pass over the 349 questions</p>
  <div class="dia-frame">{% include diagrams/chart/a05-runtime.svg %}</div>
  <figcaption><b>Flash is 56 times faster; the Mac is free.</b> Concurrency in brackets. Source: <code>nmp-ai-gateway/README.md:641–644</code>.</figcaption>
</figure>

<p class="insight">Ollama serves one call at a time and keeps the last prompt's cache, so a long system prompt goes one call at a time.</p>

## The model fits in 32 GB, but only just

| Measure | Value |
|---|---|
| in memory · on disk | 17.7 GB · 28.1 GB |
| RAM peak during the pass | 29.6 of 32 GB, swap 11.3 GiB, Chrome open |
| short chat | 30 tokens/s, first word after 0.4 s, 20–21 W |
| thinking on | 1.5× slower: 28 s against 19 s a question |

How the gateway serves eight models on the same machine is in
[eight models on one Mac](/articles/local-model-gateway/); the full accuracy ladder is
[seven ways to move one benchmark](/articles/convfinqa-seven-ways/).
