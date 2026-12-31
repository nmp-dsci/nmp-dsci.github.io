---
title: "903 videos into channel agents that cite the timestamp, grounded on 20 of 21"
short: "Channel agents that cite the second"
track: rag
order: 3
date: 2026-12-31
updated: 2026-12-31
projects: [transcript-rag]
repos: [transcript-rag-agent]
dek: >-
  The transcript corpus grew to 903 videos and 21,784 chunks, with one agent per channel that
  answers only from that channel and cites the second it was said. When the channel does not cover
  a question, it says so.
tldr:
  - q: "What does a channel agent do?"
    a: "Answers only from the chosen channels' transcripts, with a timestamped citation on every claim, and declines when nothing scores high enough."
  - q: "How was grounding tested?"
    a: "A grounding eval of 21 questions: 20 grounded, and 0 citations outside the chosen channels."
  - q: "How big is it?"
    a: "903 videos, 21,784 chunks, 2,022 backend tests and 621 frontend tests."
capabilities: [C07, C08, C14]
shows: "Turning a corpus into grounded agents, and testing the grounding rather than trusting it."
card: { stat: "20 of 21", stat_label: "answers grounded · 0 cited outside their channel" }
numbers:
  - { value: "903", n: "videos", source: "transcript-rag-agent/.lavish/s33_channels-walkthrough.html", caveat: "the live corpus" }
  - { value: "21,784", n: "chunks", source: "transcript-rag-agent/.lavish/s33_channels-walkthrough.html", caveat: "" }
  - { value: "20 / 21", n: "grounding eval", source: "transcript-rag-agent/.lavish/s33_channels-walkthrough.html", caveat: "21 questions" }
  - { value: "0", n: "out-of-scope citations", source: "transcript-rag-agent/.lavish/s33_channels-walkthrough.html", caveat: "" }
  - { value: "2,022 · 621", n: "backend · frontend tests", source: "transcript-rag-agent/.lavish/s33_channels-walkthrough.html", caveat: "" }
  - { value: "−9.73 vs −6.0", n: "cross-encoder score", source: "transcript-rag-agent/.lavish/s33_shots/06_declined.png", caveat: "best chunk against the refusal threshold" }
media:
  hero:
    kind: image
    src: /assets/media/art/channel-answer.webp
    ratio: "16:9"
    status: ready
    alt: "A channel agent answering a running question, marked grounded, with a numbered citation after each claim"
    label: "screenshot · the app, locally"
caveats:
  - "Twenty-one questions is a small grounding eval; it tests citation scope, not answer quality."
  - "A private repo: the app is summarised and shown in screenshots, never linked."
---

## A channel agent cites the second, or says the channel does not cover it

{% include media.html kind="image" src="/assets/media/art/channel-declined.webp" ratio="16:9" label="screenshot · the app"
   title="Figure · a channel agent declining a question its channels do not cover"
   alt="The agent's reply: not covered, best cross-encoder score −9.73 against a threshold of −6.0"
   caption="<b>The refusal is a number, not a mood.</b> The best chunk scored −9.73 against a threshold of −6.0, so the agent declined. Source: the app on localhost, captured for <code>.lavish/s33</code>." %}

<p class="insight">Declining is the feature: an agent that answers everything from a narrow corpus is making some of it up.</p>

The corpus is 903 videos split into 21,784 chunks. A person picks one or more channels; the agent
retrieves only from their transcripts, reranks with a cross-encoder, and answers with a citation
that links to the second each claim was said. If the best chunk scores under the threshold, the
agent declines instead of reaching.

## Grounding is tested on 21 questions, with zero out-of-scope citations

| Check | Result |
|---|---|
| grounding eval | 20 of 21 grounded |
| citations outside the chosen channels | 0 |
| backend · frontend tests | 2,022 · 621 |

<p class="insight">The out-of-scope count is the one that matters for trust: zero citations to a channel the user did not choose.</p>

The retrieval underneath is the one raced in
[eight configurations](/articles/transcript-rag-retrieval-race/); the same corpus feeds
[a forecast ledger](/articles/forecast-ledger/).
