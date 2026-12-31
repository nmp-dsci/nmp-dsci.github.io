---
title: "Six security layers, and a model's bug is still not a data leak"
short: "Six layers, none a prompt"
track: prod
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: [data-pilot]
repos: [data-qa-agent]
dek: >-
  Data Pilot turns questions into SQL over 3.2M rows of property data. What the model may touch is
  decided by six layers, and not one of them is a prompt.
tldr:
  - q: "What are the six layers?"
    a: "Sign-in, role gating, row-level security set per request, a read-only database role, a three-layer SQL guard and a no-network sandbox."
  - q: "How is it tested?"
    a: "CI asserts a user with no grant gets zero rows, through the agent and the SQL editor; a red team runs four attack classes."
  - q: "Did testing find anything?"
    a: "Two real defects: a query that could rewrite the RLS context, and a legitimate address refused as SQL. Over-blocking is a defect too."
capabilities: [C14, C12]
shows: "Securing an NL→SQL agent so a model mistake cannot become a data leak."
card: { stat: "6 layers", stat_label: "none of them a prompt · zero rows without a grant" }
numbers:
  - { value: "6", n: "enforcement layers", source: "data-qa-agent/db/init/02_rls.sql", caveat: "none is a prompt" }
  - { value: "3", n: "SQL guard layers", source: "data-qa-agent/services/data-agent/agent/sql_guardrails.py", caveat: "shape, denylist, sqlglot AST" }
  - { value: "0 rows", n: "without a grant", source: "data-qa-agent/db/init/02_rls.sql", caveat: "asserted in CI through /ask and the SQL editor" }
  - { value: "2", n: "defects found", source: "data-qa-agent/services/data-agent/agent/sql_guardrails.py", caveat: "an RLS-context rewrite; an over-block" }
  - { value: "4", n: "attack classes", source: "data-qa-agent/services/data-agent/agent/sql_guardrails.py", caveat: "rls-bypass, jailbreak-to-dml, prompt-injection, pii-exfil" }
media:
  hero:
    kind: image
    src: /assets/media/art/data-pilot-chat.webp
    ratio: "16:9"
    status: ready
    alt: "Data Pilot declining a question its marts cannot answer, with the four SQL queries that checked first"
    label: "screenshot · deployed build"
caveats:
  - "The deployed demo replays recorded answers and has been paused since 12 Oct 2026; the layers are tested in CI, not against live traffic."
---

## Six layers decide what the model may touch, and none is a prompt

| Layer | What it decides |
|---|---|
| Google OIDC | who you are |
| role gating | which routes you may call |
| Postgres row-level security, set per request | which rows exist for you |
| a read-only database role for the agent | that an application bug is still not a data leak |
| a three-layer SQL guard | which queries may run at all |
| Pyodide in WASM, no network, no filesystem | what analysis code may reach |

<p class="insight">A prompt can be talked out of a rule; a database role cannot, so the rules live where talking does not reach.</p>

## The SQL guard checks shape, words and the parsed tree

Generated and hand-typed SQL pass the same guard. A shape check comes first, then a keyword
denylist that blanks quoted text before it looks, then an sqlglot walk of the parsed statement that
rejects writes hidden in a CTE and calls that read like a SELECT but act with privilege, such as
set_config and pg_read_file.

{% include media.html kind="image" src="/assets/img/data-pilot/sql-editor-light.png" ratio="16:10" label="screenshot · deployed build"
   title="Figure · the governed SQL editor, behind the same guard as the agent"
   alt="The Data Pilot SQL editor with a read-only query and its result grid"
   caption="<b>Hand-typed SQL passes exactly the same guard as SQL the model wrote.</b> Source: <code>services/data-agent/agent/sql_guardrails.py</code>." %}

## Writing the tests found two real defects

<p class="insight">One let a query rewrite its own row-level-security context; the other refused a real address that happened to read like SQL.</p>

A deterministic injection suite runs on every pull request beside the golden pack; a promptfoo red
team adds real model traffic over four attack classes. The
[case study](/projects/data-pilot/) has the deploy, the observability and the scorecard.
