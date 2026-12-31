---
title: "97% of my commits were written with an agent: how I plan, build and review"
short: "Coding with agents, 97%"
track: plat
order: 2
date: 2026-12-31
updated: 2026-12-31
projects: []
repos: [nmp-central-ai, nmp-dsci.github.io]
dek: >-
  Since July, 1,896 commits across every repo in the portfolio, and 49 written by hand. The design
  stays human: a plan page before the code, a review loop after it, a gate before the merge.
tldr:
  - q: "How many commits were agent-written?"
    a: "1,847 of 1,896 since 1 July: 1,467 with Claude Code and 380 by the review loop. Forty-nine were by hand."
  - q: "Where does the design live?"
    a: "In a plan page per change, 488 across the repos, reviewed in the browser before any code is written."
  - q: "What stops a bad commit?"
    a: "A gate: review, tests, lint and docs run before a push, and their fixes are the review loop's 380 commits."
capabilities: [C16]
shows: "Using coding agents at scale while owning the design and the review."
card: { stat: "97%", stat_label: "of 1,896 commits written with an agent · 49 by hand" }
numbers:
  - { value: "1,896", n: "non-merge commits", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "git log --all --since=2026-07-01, every sibling repo" }
  - { value: "1,467", n: "with a Claude co-author", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "the Co-Authored-By trailer" }
  - { value: "380", n: "by the review loop", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "subject starts no-mistakes" }
  - { value: "49", n: "by hand", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "neither" }
  - { value: "97%", n: "1,847 of 1,896", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "1,467 with Claude Code + 380 by the review loop" }
  - { value: "488", n: "plan and review pages", source: "nmp-dsci.github.io/scripts/make_charts.py", caveat: "ls */.lavish/s[0-9]*.html; 190 named as plans" }
media:
  hero:
    kind: loop
    ratio: "21:9"
    status: placeholder
    alt: "A timelapse of one change: a plan page, its comments, the branch, the review loop and the merged pull request"
    brief: "One real change end to end in 10 s: the plan page filling in, comments pinned on it, commits landing on a branch, the gate going green, the PR merging."
    spec: "10–12 s muted loop · ≤ 2 MB · screen capture of this site's own refactor, s13"
caveats:
  - "A trailer counts authorship, not judgement: every agent commit was asked for, read and merged by a person."
  - "Counted with git across every sibling repo on 31 Dec 2026; private repos are counted, not shown."
---

## Since July, 49 of 1,896 commits were written by hand

<figure class="fig">
  <p class="fig-title">Figure · who wrote the commits, 1 July to 31 December 2026</p>
  <div class="dia-frame">{% include diagrams/chart/a19-commits.svg %}</div>
  <figcaption><b>An agent wrote 97% of the commits; a person wrote the plans they followed.</b> Source: <code>git log --all --no-merges</code> across the sibling repos.</figcaption>
</figure>

<p class="insight">The ratio is the uninteresting part; the interesting part is where the human work moved.</p>

## The design is decided on a plan page before the code exists

A change that touches more than one module, a contract or anything a user sees starts as a plan
page: the problem, the ground truth with file paths, exact contracts, vertical slices, and the open
decisions as form fields. I comment in the browser, the agent folds the answers in, and only then
is there a branch.

| Step | Who | Where |
|---|---|---|
| plan | me, with the agent drafting | a page per change, 488 so far |
| build | the agent | a branch |
| review | an automated loop, then me | the gate before push |
| merge | me | a pull request |

## A gate runs before every push, and its fixes are commits too

<p class="insight">380 commits came from the review loop catching what the first pass missed, before a person saw the diff.</p>

This site is built the same way: its refactor started as a plan page with eleven decisions, every
one answered before a line of the new layout was written.
