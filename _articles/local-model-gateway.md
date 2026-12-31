---
title: "Eight models on a 32 GB Mac behind one local API, measured before chosen"
short: "Eight models on one Mac"
track: mm
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [nmp-ai-gateway]
dek: >-
  Chat, speech in and out, spoken conversation, pictures and video, served from one laptop behind
  one API and a capacity bar. Every model was measured on the jobs it does before it was kept.
tldr:
  - q: "What runs on it?"
    a: "Qwen4 35B for chat and agents, Whisper, two speech models, a spoken-conversation model, Qwen-Image, LTX-2.5 video and Gemma for prompts."
  - q: "How do eight fit in 32 GB?"
    a: "They don't, all at once. Models load on demand, the capacity bar shows what is resident, and a long job checks it first."
  - q: "How were models chosen?"
    a: "On measured tasks: LTX beat Wan 31.0 to 20.5 of 40 on eight video tasks; Phonon read with zero word errors."
capabilities: [C11, C05, C13]
shows: "Serving and comparing models across modalities, measured before chosen."
card: { stat: "8 models", stat_label: "one Mac, one API · 430 tests" }
numbers:
  - { value: "17.7 GB", n: "Qwen4 35B in memory", source: "nmp-ai-gateway/README.md:9", caveat: "the largest" }
  - { value: "0.3 GB", n: "Phonon in memory", source: "nmp-ai-gateway/README.md:10", caveat: "the smallest" }
  - { value: "30 tok/s", n: "short chat", source: "nmp-ai-gateway/README.md:54", caveat: "first word after 0.4 s, 20–21 W" }
  - { value: "31.0 vs 20.5", n: "of 40, eight tasks", source: "nmp-ai-gateway/README.md:415", caveat: "LTX against Wan" }
  - { value: "WER 0.00 vs 0.05", n: "speech", source: "nmp-ai-gateway/README.md:265", caveat: "Phonon against Qwen3 VoiceDesign" }
  - { value: "430", n: "test functions", source: "nmp-ai-gateway/tests", caveat: "grep -c 'def test_'" }
  - { value: "90.8%", n: "317/349", source: "nmp-ai-gateway/README.md:641", caveat: "ConvFinQA on qwen4-local" }
media:
  hero:
    kind: image
    src: /assets/media/art/gateway.webp
    ratio: "16:9"
    status: ready
    alt: "The local AI playground: memory, GPU, CPU and storage bars, the model list, and the video page"
    label: "screenshot · the gateway, on the Mac"
caveats:
  - "A private repo: summarised and shown in screenshots, never linked."
  - "The cloned voice the gateway can speak in is never published; the films on this site are silent cuts."
---

## Eight models share a 32 GB Mac, but the two largest cannot load together

<figure class="fig">
  <p class="fig-title">Figure · the memory each model holds when loaded, on a 32 GB Mac</p>
  <div class="dia-frame">{% include diagrams/chart/a18-models.svg %}</div>
  <figcaption><b>The chat and video models cannot share the machine.</b> Source: <code>nmp-ai-gateway/README.md:7–16</code>.</figcaption>
</figure>

<p class="insight">The capacity bar exists because Ollama never refuses: a long job reads it first, or the machine swaps.</p>

Every model sits behind one local API, and the playground pages are thin clients of the same
routes. Models load on first use and the chat model unloads itself after five idle minutes, so the
bar shows what is resident, what it costs in memory and power, and whether a long job should wait.

## Each model earned its place on a measured task

| Job | Measured | Result |
|---|---|---|
| chat | short reply | 30 tokens/s, first word 0.4 s, 20–21 W |
| speech out | word error rate | Phonon 0.00, Qwen3 VoiceDesign 0.05 |
| video | eight tasks, scored out of 40 | LTX 31.0, Wan 20.5 |
| agents | ConvFinQA's 349 questions | 90.8%, see [the 35B article](/articles/local-35b-on-a-mac/) |

<p class="insight">Choosing a model is an eval like any other: the same tasks, a score each, and the loser written down.</p>

The pictures behind [The Night Post](/articles/agents-that-make-films/) were painted here, by the
image model, in about 70 minutes.
