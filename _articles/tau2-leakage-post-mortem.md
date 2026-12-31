---
title: "The optimiser read the test scripts: a leakage post-mortem, and what 49 of 60 still means"
short: "A leakage post-mortem"
track: evals
order: 4
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [tau2-loop]
dek: >-
  A τ²-bench banking agent climbed from 2 to 49 of 60 train tasks and its cost per conversation fell
  from $1.74 to $0.80. Then an audit found the workflow library had been researched from the test
  questions, so no held-out number survives.
tldr:
  - q: "What leaked?"
    a: "The workflow library the agent reads. From its third round it was researched from every test question's customer script."
  - q: "What still stands?"
    a: "The train results, 49 of 60 by v30, and the cost per conversation, $1.74 → $0.80. Not one test number from v8 on."
  - q: "What would a clean number need?"
    a: "Questions no library round has read. Until then the honest claims are train, 49 of 60, and the cost per conversation."
capabilities: [C09, C03, C07]
shows: "Finding and owning leakage in an optimisation loop, and saying exactly which numbers it voids."
card: { stat: "49 of 60", stat_label: "train only · the test split leaked into the library" }
numbers:
  - { value: "2 → 49", n: "of 60 train tasks", source: "tau2-loop/README.md:172", caveat: "v1 → v30, split v3" }
  - { value: "$1.74 → $0.80", n: "per conversation", source: "tau2-loop/.lavish/s17_banking-v7-writeup.html:160", caveat: "v4 → v7, train, agent + customer at API prices" }
  - { value: "37 of 37", n: "test questions researched", source: "tau2-loop/.lavish/s40_optimization-loop-plan.html", caveat: "in library round r3, 8 Oct 2026" }
  - { value: "37 of 53", n: "library jobs", source: "tau2-loop/.lavish/s40_optimization-loop-plan.html", caveat: "hold test research in r20; 9 hold only test research" }
  - { value: "5 of 7", n: "test conversations", source: "tau2-loop/.lavish/s40_optimization-loop-plan.html", caveat: "that relied only on test-only jobs, passed" }
  - { value: "8 fixed · 0 broken", n: "37 test tasks", source: "tau2-loop/README.md:169", caveat: "v4's gate, p 0.004, before the library existed" }
  - { value: "19.8 vs 28.4", n: "tool calls a conversation", source: "tau2-loop/.lavish/s17_banking-v7-writeup.html:159", caveat: "v7 against v4, train" }
  - { value: "0.99M vs 1.72M", n: "agent tokens a conversation", source: "tau2-loop/.lavish/s17_banking-v7-writeup.html:158", caveat: "v7 against v4, train, cache reads included" }
media:
  hero:
    kind: image
    src: /assets/media/tiles/tau2.webp
    ratio: "21:9"
    status: ready
    alt: "The tau2-loop console replaying a failed airline task: 0 of 3 expected actions made, and the database did not match gold"
    label: "screenshot · local console"
caveats:
  - "From v8 on, every test score is contaminated; the train scores are in-sample by definition."
  - "v4's test gate (8 fixed, 0 broken, p 0.004) predates the library and stands, but it is one comparison, not a score to quote."
  - "Cost is the SDK's API-price estimate for runs billed to a subscription, and v7 and v4 ran at different effort settings."
---

## The banking agent climbed from 2 to 49 of 60 train tasks

<figure class="fig">
  <p class="fig-title">Figure · banking train tasks passed, by agent version</p>
  <div class="dia-frame">{% include diagrams/chart/a07-tau2.svg %}</div>
  <figcaption><b>Every bar is train; from the amber rule down, the library had read the test scripts.</b> Source: <code>tau2-loop/README.md:165–172</code>.</figcaption>
</figure>

<p class="insight">The climb is real on train, and that is all it can be: no number after v8 says anything about tasks the library never read.</p>

τ²-bench plays a customer against a policy agent and checks the database the conversation leaves
behind. The loop optimised the banking agent's prompt, its tools and, from v7, a library of
workflows it can look up mid-conversation.

## An audit found the library had been researched from the test questions

On 8 Oct 2026 the library's third round was built by researching each question's customer script,
train and test alike. A later audit counted the damage:

| What the audit found | Count |
|---|---|
| test questions researched into the library | 37 of 37 |
| library jobs holding test research, round r20 | 37 of 53 |
| jobs holding only test research | 9 |
| test conversations relying only on those 9, and passing | 5 of 7 |

<p class="insight">It was a decision, not a bug: researching every script was the right call for a library and the wrong one for a benchmark.</p>

## Cost per conversation fell by more than half, and that result survives

Between v4 and v7 the cost of a train conversation, agent and simulated customer at API prices,
fell from $1.74 to $0.80, on 19.8 tool calls against 28.4 and 0.99M agent tokens against 1.72M.
Cost does not depend on which questions the library saw. A clean test number needs questions no
library round has read, and none exists yet.
