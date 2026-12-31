---
title: "Retrieval you can prove: eight configurations raced on a chunk-labelled golden set"
short: "Eight retrievers, one golden set"
track: rag
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: [transcript-rag]
repos: [transcript-rag-agent]
dek: >-
  A RAG workbench over 102 transcripts races eight retrieval configurations on questions labelled
  down to the chunk, and re-scores every committed run in CI. Retrieval matched the full transcript
  at a sixth of the tokens.
tldr:
  - q: "What is raced?"
    a: "Eight configurations: BM25 and dense retrieval fused, HyDE, multi-query and contextual retrieval, over the same chunk-labelled questions."
  - q: "What won?"
    a: "Single-hop retrieval matched full-transcript answers at 0.93 similarity on 2,997 prompt tokens instead of 18,295: 6.1× fewer."
  - q: "How far to trust it?"
    a: "Twenty questions, and the shipped judge grades its own model's answers; one cross-provider re-judge reproduced the ranking."
capabilities: [C08, C02, C10]
shows: "RAG evaluation discipline: a labelled golden set, an ablation and a gate in CI."
card: { stat: "6.1×", stat_label: "fewer tokens at 0.93 answer parity · 20 questions" }
numbers:
  - { value: "102", n: "videos", source: "transcript-rag-agent/dashboard/evaluation.json", caveat: "2,827 chunks from 61 channels" }
  - { value: "8", n: "configurations", source: "transcript-rag-agent/src/rag/query_transform.py", caveat: "raced over the same 20 questions" }
  - { value: "0.93", n: "answer similarity", source: "transcript-rag-agent/dashboard/evaluation.json", caveat: "RAG against the full transcript" }
  - { value: "2,997 vs 18,295", n: "prompt tokens", source: "transcript-rag-agent/dashboard/evaluation.json", caveat: "6.1× fewer" }
  - { value: "20", n: "labelled questions", source: "transcript-rag-agent/src/evals/ir_metrics.py", caveat: "recall@k, MRR and NDCG@10 from chunk ids, no LLM" }
media:
  hero:
    kind: image
    src: /assets/img/transcript-rag/demo-scoreboard.png
    ratio: "21:9"
    status: ready
    alt: "The Transcript RAG scoreboard from the deployed build: twenty judged questions, the RAGAS rubric and composite score per thousand tokens"
    label: "screenshot · deployed build"
caveats:
  - "Twenty questions is a small golden set; the ranking is a direction, not a precise gap."
  - "The shipped judge is the same model that writes the answers, and the scoreboard says so in a banner; a gpt-5.5 re-judge reproduced the ranking."
---

## Retrieval matched the full transcript on a sixth of the tokens

<figure class="fig">
  <p class="fig-title">Figure · answer quality against tokens spent, by retrieval setup</p>
  <div class="dia-frame">{% include diagrams/chart/transcript-rag-tokens.svg %}</div>
  <figcaption><b>Single-hop answers at 6.1× fewer tokens; more agency costs more and buys less.</b> Source: <code>dashboard/evaluation.json</code>.</figcaption>
</figure>

<p class="insight">The headline is a cost finding: the same answer quality for 2,997 prompt tokens instead of 18,295.</p>

## Each golden question names the chunks that answer it

The golden set labels the chunks a correct answer needs, so retrieval is scored from chunk ids
alone: recall@k, MRR and NDCG@10, deterministic and free. The answer is then scored separately,
under a frozen RAGAS rubric for faithfulness, relevancy and context precision.

| Part | What it does |
|---|---|
| hybrid retrieval | BM25 and MiniLM embeddings, fused by reciprocal rank |
| query side | HyDE and multi-query rewrites |
| index side | contextual retrieval: each chunk carries its video's context |
| reranker | an ms-marco cross-encoder, local on CPU |
| CI | every committed run re-scored against its snapshot |

## The scoreboard argues against its own numbers

<p class="insight">It ranks setups by composite score per thousand tokens, under two warnings it raises itself: self-graded, and scored on 71 videos.</p>

The deployed build ran read-only with no inference, and has been paused since October; the
[case study](/projects/transcript-rag/) has the recording. The same corpus later grew into
[agents per channel](/articles/channel-agents/).
