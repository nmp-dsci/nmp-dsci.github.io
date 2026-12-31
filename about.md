---
layout: page
title: About
permalink: /about/
summary: >-
  Data scientist in Sydney working in AI engineering: agents, evals, fine-tuning, RAG and local
  models, with three systems deployed to AWS, one optimisation loop on a public benchmark, and a
  write-up of each result with its baseline and its caveat.
---

I'm **Nathan Phillips**, a data scientist in Sydney who builds AI systems and then measures them.

- **End to end** — the data layer, the agent loop, the eval harness and the deploy; then I run them.
- **Four case studies, {{ site.articles.size }} article{% if site.articles.size != 1 %}s{% endif %}** — three systems deployed to AWS, one loop on a public benchmark, and write-ups across six tracks.
- **The eval is part of the product** — each result says what it scores, on which fixed set, graded by whom, and what would have stopped a worse version shipping.

**If you only read one thing:** [Seven ways to move one benchmark](/articles/convfinqa-seven-ways/) — prompt search, a gate, one session, fine-tuning and a local 35B model, all scored on the same questions.

<figure class="fig">
  <p class="fig-title">Figure · the production rubric, scored across the four systems</p>
  <div class="dia-frame">{% include diagrams/chart/portfolio-scorecards.svg %}</div>
  <figcaption><b>Twenty-five of thirty-six dimensions shipped, and the other eleven say why not.</b>
  Source: each case study's <code>production.rubric</code>, recomputed by
  <code>scripts/lint_case_study.py</code>. The full matrix is on <a href="/production/">the production page</a>.</figcaption>
</figure>

## Sixteen capabilities, each with the articles that evidence it {#skills}

<div class="table-scroll">
<table class="skm">
  <thead><tr><th>ID</th><th>Capability</th><th>Evidenced in</th></tr></thead>
  <tbody>
  {%- for c in site.data.capabilities %}
  {%- assign cid = c[0] %}{% assign cap = c[1] %}
  {%- assign hits = site.articles | where_exp: "a", "a.capabilities contains cid" | sort: "order" %}
  <tr><td class="id">{{ cid }}</td><td>{{ cap.name }}</td><td{% if cap.gap and hits.size == 0 %} class="gap"{% endif %}>
  {%- if hits.size > 0 %}{% for a in hits %}<a href="{{ a.url | relative_url }}">{{ a.short | default: a.title }}</a>{% unless forloop.last %} · {% endunless %}{% endfor %}
  {%- elsif cap.gap %}a gap: {{ cap.gap }}
  {%- elsif cap.note %}{{ cap.note }}
  {%- else %}—{% endif %}</td></tr>
  {%- endfor %}
  </tbody>
</table>
</div>

<p class="insight">The capabilities come from a private year review of this work; C15 stays a gap until a system has outside users.</p>

## The four systems — three deployed to AWS, one on a public benchmark

- **[ConvFinQA Agent](/projects/convfinqa-agent/)** — multi-turn financial Q&A over filings; prompt search took 73.0% to 77.1% on 770 held-out questions, and one Claude session scored 90.5% on the 349-question gate split.
- **[DataAgentBench Loop](/projects/dataagentbench/)** — an SQL-writing agent on a public data benchmark; 44.0% → 90.4% Pass@1 in five rounds, in-sample, one trial and never submitted.
- **[Data Pilot](/projects/data-pilot/)** — a conversational data agent over ~3.2M rows of NSW property data; natural language in, governed SQL out, row-level security per user; 9/9.
- **[Transcript RAG](/projects/transcript-rag/)** — an evaluation-first retrieval workbench; eight configurations on one chunk-labelled golden set; parity at 6.1× fewer tokens.

The three deployed ones ran in **demo mode** — read-only, keyless, no inference — because a no-login app with a live model has an unbounded abuse bill. All three were paused on 12 Oct 2026, which took the AWS account from $29.13 to $0.81 a month; one command resumes each on the same URL. DataAgentBench runs locally on the shared platform and is scored, not served.

## How they were built — three practices, one path

- **[The eval loop](/practices/eval-loop/)** — golden set → judge → gate → ship → trace → diagnose → next version, refused versions included.
- **[Ways of working](/practices/ways-of-working/)** — plan in the browser, build on a branch, validate through a gate, ship on merge.
- **[Production at 10 / 100 / 1,000 concurrent users](/practices/production-scale/)** — what was deployed, what changes at each rung, the arithmetic behind the sizing.

## What I work with — tools I have shipped, not surveyed

- **Agents** — planning and execution loops, tool use, governed text-to-SQL, typed multi-agent pipelines, one-session Agent SDK runtimes
- **Evals** — golden sets, deterministic graders, cross-family LLM judges, promotion gates on paired per-question flips rather than averages
- **Fine-tuning and local models** — LoRA SFT and DPO on rented GPUs, each scored on the questions of the model it would replace; a 35B model served on a 32 GB Mac
- **RAG** — retrieval strategies benchmarked head to head (HyDE, multi-query, contextual retrieval, rank fusion) on recall@k, MRR and NDCG
- **Guardrails** — deterministic policy gates between the model and its tools: row-level security, SQL AST guards, WASM sandboxes, red-team suites graded on system state
- **Production** — Terraform, keyless OIDC deploys, OpenTelemetry tracing, SLOs, cost per answer and the caps that bound the worst day

## This site — built the way the systems are built

*One Markdown file per case study and article against a documented contract, validated by a lint that refuses a claim without a repo path, and rebuilt on merge.*
