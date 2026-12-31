---
title: "Commentary into a testable ledger: 360 theses, 99.6% quote fidelity, 13 hits so far"
short: "A forecast ledger from commentary"
track: rag
order: 4
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [transcript-rag-agent, rotation-tracker, market-getdata]
dek: >-
  Four years of one macro commentator's podcast became 1,317 quoted calls and 360 theses, each
  checked against the transcript with no model in the loop. Most cannot be settled by a price yet,
  and the ledger says so.
tldr:
  - q: "How is a quote checked?"
    a: "By string match against the transcript, no LLM: 1,317 of 1,322 found verbatim, 99.6%. The five that weren't were dropped."
  - q: "How many came true?"
    a: "Of 360 theses, a market series could settle 37: 13 hit, 15 missed, 9 still live. Every verdict was checked by hand."
  - q: "What about the rest?"
    a: "323 are structural or have no fitting series. Reporting them as open is the honest result, not a gap to hide."
capabilities: [C10, C02, C01]
shows: "Designing an evaluation for an open-ended domain, and reporting mostly unresolved results honestly."
card: { stat: "99.6%", stat_label: "of 1,322 quotes found verbatim · no model in the check" }
numbers:
  - { value: "98", n: "episodes sampled", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "Dec 2022 → Dec 2026, two a month, seeded" }
  - { value: "1,317 of 1,322", n: "quotes verbatim", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "99.6%, string match, no LLM" }
  - { value: "360", n: "theses", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "176 appear in only one episode" }
  - { value: "13 · 15 · 9", n: "hit · missed · live", source: "transcript-rag-agent/.lavish/s31_*.html", caveat: "the 37 a series could settle, checked by hand" }
  - { value: "3 · 10 · 5", n: "of 75 core views", source: "transcript-rag-agent/.lavish/s31_*.html", caveat: "views in four or more episodes; 57 unscored" }
  - { value: "≈ $7–12", n: "the whole run", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "at API list prices" }
  - { value: "9,933", n: "calls from 199 weekly wraps", source: "rotation-tracker/.lavish/s02_text-mining-results.html", caveat: "3 dropped for an unfound quote; $32.75" }
  - { value: "15", n: "topics", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "one consolidation call each" }
  - { value: "~10%", n: "of 215 mapped", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "3 of the top 30 were mis-mapped, then fixed" }
  - { value: "91", n: "theses past their own deadline", source: "transcript-rag-agent/.lavish/s30_*.html", caveat: "still read open" }
media:
  hero:
    kind: image
    ratio: "21:9"
    status: placeholder
    alt: "An anonymised slice of the ledger: theses, their first and last mention, the market series and the verdict"
    brief: "Five ledger rows with the speaker and show removed: thesis, episodes, first → last seen, the series it maps to, and hit / missed / live."
    spec: "≤ 200 KB AVIF · anonymised: no names, no show, no channel · private repo, UI only"
caveats:
  - "The commentator and the show are left out on purpose; the method is the point, and the ledger is not investment advice."
  - "The tests are model-chosen: a model reads each claim and states what would settle it; two systematic errors were found and fixed by hand."
---

## Of 360 theses, a price series could settle 37

<figure class="fig">
  <p class="fig-title">Figure · 360 theses by what a market series can say about them</p>
  <div class="dia-frame">{% include diagrams/chart/a13-ledger.svg %}</div>
  <figcaption><b>Most of a commentator's views cannot be settled by one number.</b> Source: <code>transcript-rag-agent/.lavish/s31</code>, anonymised.</figcaption>
</figure>

<p class="insight">The slow regime calls landed; the short-term "pullback coming" calls mostly missed.</p>

## Every quote is checked by string match, and none by a model

| Stage | Output | Check |
|---|---|---|
| sample | 98 episodes, two a month, seeded | dates from the feed |
| extract | 1,317 calls with a quote | quote found verbatim: 1,317 of 1,322 |
| group | 360 theses over 15 topics | 176 appear in only one episode |
| map | 215 to a market series | 3 of the top 30 were wrong, so ~10% expected |
| score | 37 settled | every verdict read by hand |

A model reads each claim, never the later prices, and states what would settle it: a level or a
move, with a deadline if the claim had one. Code then walks the daily series from the date it was
first said.

## A second source, a weekly market wrap, gave 9,933 calls

<p class="insight">The same extractor ran over 199 weekly wraps in a public repo: 9,933 calls kept, 3 dropped for a quote it could not find.</p>

The status rule is the weak layer: 91 theses past their own deadline still read "open". Fixing how
a thesis resolves is worth more than more episodes.
