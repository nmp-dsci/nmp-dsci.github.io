---
title: "Agents that make films: 10 of 10 segments passed the judge on the first try"
short: "Agents that make films"
track: mm
order: 1
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [reels-agent, nmp-ai-gateway]
dek: >-
  A pipeline of agents rebuilds a film segment by segment in Remotion, with a judge that has to pass
  each one. The same techniques then made two originals: an explainer and a 30-second story painted
  on a Mac.
tldr:
  - q: "How does the pipeline work?"
    a: "Code proposes the cuts, a scout agent confirms them, a foundation agent builds the shared look, and a builder and a judge loop on each segment to 7.5."
  - q: "How well did it do?"
    a: "A 35-second reference film: 10 of 10 segments passed on the first try, scoring 8.3 to 9.5, for about $16 notional."
  - q: "What did it make of its own?"
    a: "A 63-second explainer with every line sourced from its document, and The Night Post: 20 pictures painted locally, moved by code."
capabilities: [C05, C07, C10]
shows: "Multimodal pipelines where every step has an automatic check, and knowing what the models still cannot do."
card: { stat: "10 of 10", stat_label: "segments past the judge, first try · 8.3–9.5" }
numbers:
  - { value: "10 of 10", n: "segments, first try", source: "reels-agent/experiments/e03-*/README.md:62", caveat: "the judge passes at 7.5, at most three tries" }
  - { value: "8.3–9.5", n: "judge scores", source: "reels-agent/experiments/e03-*/README.md:62", caveat: "judged on feel against the reference" }
  - { value: "0.838", n: "whole-film SSIM", source: "reels-agent/experiments/e03-*/README.md:64", caveat: "photo segments 0.60–0.82" }
  - { value: "≈ $16", n: "notional", source: "reels-agent/experiments/e03-*/README.md:65", caveat: "about $11 to build plus the scout's $4.62" }
  - { value: "2.5", n: "words a second, at most", source: "reels-agent/experiments/e04-explain-s53/README.md:25", caveat: "the explainer's pace check; it caught one beat at 2.55" }
  - { value: "20", n: "pictures", source: "reels-agent/experiments/e06-night-post/README.md", caveat: "Qwen-Image 2.1 Turbo on the Mac" }
  - { value: "≈ 70 min", n: "to paint all 20", source: "reels-agent/experiments/e06-night-post/README.md:113", caveat: "about 3½ minutes a picture" }
media:
  hero:
    kind: loop
    src: /assets/media/tiles/explainer.mp4
    poster: /assets/media/tiles/explainer.webp
    ratio: "16:9"
    status: ready
    alt: "The explainer film: fifteen systems sort into four strong, nine partly built and two skipped"
    label: "made by a coding agent"
caveats:
  - "The reference film the pipeline rebuilt is someone else's work, so none of it is shown here; the two films on this page are original."
  - "The judge scores on feel against the reference; SSIM is the automatic check, and it does not gate."
---

## Ten segments passed a judge on the first try

<figure class="fig">
  <p class="fig-title">Figure · the judge's score for each rebuilt segment, pass at 7.5</p>
  <div class="dia-frame">{% include diagrams/chart/a14-judge.svg %}</div>
  <figcaption><b>Every segment cleared the line without a second try.</b> Source: <code>reels-agent/experiments/e03-*/README.md</code>.</figcaption>
</figure>

<p class="insight">The judge is an agent with a rubric and a threshold, so "looks right" becomes a score the pipeline can act on.</p>

| Stage | Who | Output |
|---|---|---|
| ingest | code | every frame, the scene-cut scores, a motion curve |
| scout | agent | the segments, with a spec and measurable checks for each |
| foundation | agent | the shared tokens, fonts and components |
| segment loop | builder and judge agents | a Remotion try per render; pass at 7.5, three tries at most |
| assemble | code | one film, compared with the original |

The judge never sees the code, and SSIM is measured but does not gate.

## The same techniques made two originals, a sourced explainer and a painted story

| Film | Made by | The check that held it |
|---|---|---|
| the explainer, at the top of this page, 63 s | a coding agent writing Remotion | every line verbatim from its document, at most 2.5 words a second |
| The Night Post, 30 s | Qwen-Image on the Mac for the pictures, Remotion for the motion | 20 pictures, about 70 minutes to paint |

{% include media.html kind="loop" src="/assets/media/tiles/night-post.mp4" poster="/assets/media/tiles/night-post.webp" ratio="4:5" fit="contain"
   label="painted on the Mac" title="Figure · The Night Post, 20 pictures and no video model"
   alt="A fox postman in a yellow coat outside a village post office at dusk, under the title The Night Post"
   caption="<b>Qwen paints the layers; Remotion moves them.</b> Rain, stars, blinks and lettering are drawn in code. Source: <code>reels-agent/experiments/e06-night-post/</code>, the silent cut." %}

<p class="insight">Cameras, light and weather work from stills; bodies do not act: the fox's legs never pedal.</p>

How the image model is served, beside seven others on the same Mac, is in
[eight models on one Mac](/articles/local-model-gateway/).
