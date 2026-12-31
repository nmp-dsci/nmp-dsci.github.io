---
title: "Same score, 78% fewer input tokens: auditing where an agent's context goes"
short: "Where the tokens go"
track: evals
order: 5
date: 2026-12-31
updated: 2026-12-31
projects: [transcript-rag]
repos: [DABStep-loop, transcript-rag-agent, tau2-loop]
dek: >-
  Three systems, three token audits, one finding: most of what an agent reads is not doing any
  work. Each fix left between a sixth and a quarter of the input, and two were checked at the same quality.
tldr:
  - q: "What was the biggest cut?"
    a: "Transcript RAG: 2,997 prompt tokens instead of 18,295 for the full transcript, at 0.93 answer similarity, 6.1× fewer."
  - q: "Did the score hold?"
    a: "DABStep's lean harness went from 227k to 49k input tokens a question with the same score over three passes each."
  - q: "What didn't work?"
    a: "Pruning tool outputs: the agent re-opened them, added a call per question and lost three list answers on one pass."
capabilities: [C13, C07]
shows: "Cost engineering for agents, measured per question rather than guessed."
card: { stat: "−78%", stat_label: "input tokens a question · DABStep · same score" }
numbers:
  - { value: "227k → 49k", n: "input tokens a question", source: "DABStep-loop/.lavish/s03_harness-findings.html", caveat: "−78%, the same score over three passes each" }
  - { value: "−28%", n: "cost a question", source: "DABStep-loop/.lavish/s03_harness-findings.html", caveat: "the lean harness, on the same ten questions" }
  - { value: "2,997 vs 18,295", n: "prompt tokens", source: "transcript-rag-agent/dashboard/evaluation.json", caveat: "at 0.93 answer similarity" }
  - { value: "6.1×", n: "fewer tokens", source: "transcript-rag-agent/dashboard/evaluation.json", caveat: "RAG against the full transcript" }
  - { value: "7.27M → 1.74M", n: "price-weighted input, 5 tasks", source: "tau2-loop/.lavish/s10_banking-token-audit.html", caveat: "−76%; 85% of agent input read back from cache" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "A token waterfall: where one question's input tokens go, before and after the lean harness"
    brief: "One DABStep question's input as a waterfall: the system prompt, the inherited connector tools, the title call, tool outputs and history; then the same question once the lean harness drops the inherited tools and the title call."
    spec: "≤ 200 KB AVIF · drawn from DABStep-loop's run records · public repo"
caveats:
  - "Three systems measure three different things: input tokens, prompt tokens and price-weighted input. Each bar is indexed to its own before."
  - "Answer similarity is not correctness: 0.93 says the RAG answer reads like the full-transcript one."
---

## Three context fixes left between a sixth and a quarter of the input

<figure class="fig">
  <p class="fig-title">Figure · input left after each fix, as a share of its own before</p>
  <div class="dia-frame">{% include diagrams/chart/a08-tokens.svg %}</div>
  <figcaption><b>Each fix dropped most of the input; DABStep and Transcript RAG held their quality.</b> Each bar is indexed to its own system's before. Sources: <code>DABStep-loop/.lavish/s03</code>, <code>transcript-rag-agent/dashboard/evaluation.json</code>, <code>tau2-loop/.lavish/s10</code>.</figcaption>
</figure>

<p class="insight">The audit is the same each time: count what the model reads per question, then remove what does not change the answer.</p>

## DABStep sent inherited tools on every call, and dropping them cut 78%

The lean harness removed the connector tools the agent had inherited and a title call it did not
need: 227k input tokens a question became 49k and the cost a question fell 28%, with the same
score over three passes each.

A variant that also pruned old tool outputs lost: the agent
re-opened them, spent an extra call a question, and dropped three list answers on one pass.

## Retrieval beat the full transcript at a sixth of the tokens

<figure class="fig">
  <p class="fig-title">Figure · Transcript RAG answer quality against tokens, by setup</p>
  <div class="dia-frame">{% include diagrams/chart/transcript-rag-tokens.svg %}</div>
  <figcaption><b>Single-hop retrieval matches the full transcript; more agency costs more and buys less.</b> Source: <code>dashboard/evaluation.json</code>.</figcaption>
</figure>

<p class="insight">The agentic setups spent three and eight times as much and returned nothing extra on grounding.</p>

tau2's banking audit found the third case: the transcript went as one text block, so the cache read
none of it back. Once each turn sent its own block with a cache mark on the last, 85% of agent
input came back from cache, and the same five tasks fell from 7.27M to 1.74M price-weighted input.
