---
title: "Forecast first, then load-test: nine queue cells, all within 6% of the prediction"
short: "Load-tested against a forecast"
track: prod
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: [data-pilot]
repos: [data-qa-agent]
dek: >-
  Before the load test, a formula predicted how long a queue of agent requests would take to drain.
  Then nine cells of workers and service times were measured against it.
tldr:
  - q: "What was predicted?"
    a: "Drain time as the ceiling of N over W, times S: requests, workers and seconds per request, written down before any run."
  - q: "How close was it?"
    a: "All nine cells drained within 0.5–6% of the forecast, and 150 of 150 requests over ten runs were served, none shed."
  - q: "Did more workers scale?"
    a: "Three workers ran 2.97–2.99 times faster than one, and five ran 4.87–4.98 times faster."
capabilities: [C11, C12, C13]
shows: "Capacity planning for an LLM app, checked against a forecast made first."
card: { stat: "≤ 6%", stat_label: "error in all nine cells · 150 of 150 served" }
numbers:
  - { value: "9", n: "cells", source: "data-qa-agent/scripts/wsweep.py", caveat: "1, 3, 5 workers × 10, 30, 60 s service, 15 users each" }
  - { value: "0.5–6%", n: "error against ⌈N/W⌉×S", source: "data-qa-agent/out/wsweep/summary.json", caveat: "the worst is the shortest run" }
  - { value: "2.97–2.99×", n: "3 workers", source: "data-qa-agent/out/wsweep/summary.json", caveat: "against one" }
  - { value: "4.87–4.98×", n: "5 workers", source: "data-qa-agent/out/wsweep/summary.json", caveat: "against one" }
  - { value: "150 of 150", n: "requests served", source: "data-qa-agent/out/wsweep/summary.json", caveat: "over ten cells, the grid plus one at concurrency 4; nothing shed" }
media:
  hero:
    kind: loop
    ratio: "21:9"
    status: placeholder
    alt: "A queue of requests draining through one, three and five workers"
    brief: "Fifteen requests as tokens in a Redis stream, draining through 1, 3 and 5 workers side by side, each lane's clock stopping at its measured drain time."
    spec: "8–10 s muted loop · ≤ 1.5 MB · Remotion from out/wsweep/summary.json"
caveats:
  - "A synthetic load with fixed service times, so it tests the queue and the workers, not model latency."
  - "Sized for the 100-user rung; the deployed demo ran the 10-user rung and is paused."
---

## Nine cells, and every one drained within 6% of the forecast

<figure class="fig">
  <p class="fig-title">Figure · rung-100 load sweep, nine worker × service-time cells</p>
  <div class="dia-frame">{% include diagrams/chart/data-pilot-sizing.svg %}</div>
  <figcaption><b>The next rung is sized by measurement, not by guess.</b> The worst error is the shortest run, and nothing was shed. Source: <code>scripts/wsweep.py</code>, <code>out/wsweep/summary.json</code>.</figcaption>
</figure>

<p class="insight">Writing the formula down first is what makes the test a test: the run can only agree with it or not.</p>

A Redis Streams queue sits in front of the agent workers. The forecast is ⌈N/W⌉×S: with N requests,
W workers and S seconds of service, the queue drains in that many seconds if the workers scale.
The sweep ran 1, 3 and 5 workers against 10, 30 and 60 second service times, 15 users per cell.

## Workers scaled almost perfectly, and nothing was shed

| Workers | Speed-up against one | Requests |
|---|---|---|
| 3 | 2.97–2.99× | all served |
| 5 | 4.87–4.98× | all served |
| all nine cells | within 0.5–6% of ⌈N/W⌉×S | 150 of 150 over ten runs, none shed |

<p class="insight">Near-linear scaling says the bottleneck is the model call, which is the cost the queue exists to meter.</p>

The whole ladder from 10 to 1,000 users is on
[the production-scale practice](/practices/production-scale/).
