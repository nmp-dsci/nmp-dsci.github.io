---
title: "One MLflow, one Postgres, thirteen projects: a platform for a one-person lab"
short: "One platform, thirteen projects"
track: plat
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [nmp-central-ai]
dek: >-
  One Docker Compose stack serves every project in the portfolio: tracking, databases, object
  storage, traces and one look for every review page. Build or buy was decided by a scored rubric.
tldr:
  - q: "What does it run?"
    a: "Postgres with pgvector, MinIO, MLflow 3.16 and DbGate, plus ClickHouse, Redis and Langfuse for traces, in one compose stack."
  - q: "Why both MLflow and Langfuse?"
    a: "Scored on the whole surface they landed 72% and 74%, but they lead different halves, so the job was split, not swapped."
  - q: "What does the cloud cost?"
    a: "The AWS account went from $29.13 to $0.81 a month by pausing four App Runner demos, which resume on the same URL."
capabilities: [C12, C13]
shows: "Platform engineering for a small team, with build-or-buy decided by a scored rubric."
card: { stat: "11 of 13", stat_label: "projects on one MLflow · $0.81 a month on AWS" }
numbers:
  - { value: "13", n: "projects", source: "nmp-central-ai/registry/projects.yaml", caveat: "P1–P14, no P10" }
  - { value: "11 · 9 · 6 · 4", n: "MLflow · house UI · Postgres · AWS demo", source: "nmp-central-ai/registry/projects.yaml", caveat: "of the 13" }
  - { value: "72% vs 74%", n: "MLflow vs Langfuse, weighted", source: "nmp-central-ai/.lavish/s04_observability-mlflow-vs-langfuse.html", caveat: "Langfuse wins GenAI observability 48–26" }
  - { value: "$29.13 → $0.81", n: "a month, GST included", source: "nmp-central-ai/.lavish/s05_aws-pause-plan.html:176", caveat: "four App Runner demos paused on 12 Oct 2026" }
  - { value: "95%", n: "of AWS spend", source: "nmp-central-ai/.lavish/s05_aws-pause-plan.html:71", caveat: "App Runner: $25.24 of $26.48 before GST" }
  - { value: "80", n: "test functions", source: "nmp-central-ai/tests/test_registry.py", caveat: "across nmp-central-ai/tests/" }
media:
  hero:
    kind: image
    src: /assets/media/art/dbgate.webp
    ratio: "16:9"
    status: ready
    alt: "DbGate on the central Postgres: one database per project down the side and a query against a property-sales mart"
    label: "screenshot · the platform, locally"
caveats:
  - "A one-person lab: the platform serves one developer's projects, so it has never been load-tested by a team."
---

## Thirteen projects take what they need from one platform

<figure class="fig">
  <p class="fig-title">Figure · what the 13 registered projects share</p>
  <div class="dia-frame">{% include diagrams/chart/a17-shared.svg %}</div>
  <figcaption><b>One MLflow for 11 of the 13; the other two are ETL jobs with no MLflow use.</b> Source: <code>registry/projects.yaml</code>.</figcaption>
</figure>

<p class="insight">Rule zero is in the contract: no project starts its own MLflow, Postgres, MinIO, database UI or gateway.</p>

The registry is the source of truth. It names each project's experiments, its database and roles,
its trace backend, its colour and its AWS demo. `make check` runs each project's smoke command,
which must log at least one run or trace with no paid model call.

| Service | What it holds |
|---|---|
| Postgres with pgvector | one database per project, roles declared in the registry |
| MinIO | MLflow's artifacts, behind an S3 API |
| MLflow 3.16 | runs, prompts, the model registry |
| Langfuse, with ClickHouse and Redis | GenAI traces |
| DbGate | a browser onto every database |

## MLflow and Langfuse scored 72% and 74%, so the job was split

<p class="insight">A near-tie hid the real shape: Langfuse won GenAI observability 48 to 26, and MLflow won the run-and-model ledger.</p>

Traces may move to Langfuse; runs, params and artifacts stay in MLflow, because Langfuse has no
artifact store and no params table.

## Pausing four demos took AWS from $29.13 to $0.81 a month

App Runner was 95% of the bill. Pausing keeps each service's URL, where deleting would lose it, and
App Runner closed to new customers in April, so pause is the only safe off switch.
