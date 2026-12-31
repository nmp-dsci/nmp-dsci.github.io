# AGENTS.md — nmp-dsci.github.io

The site is a Jekyll build with three content collections and one executable
contract. Read `DESIGN.md` for the visual brief and
`scripts/lint_case_study.py` for the rules that are enforced rather than
described. This file covers the one thing neither of those said out loud: how a
page presents what it knows.

---

## Presentation mode — how every page presents information

Every published page is a presentation, not an essay. The unit is a **slide**:

```
ASSERTION HEADLINE  — a claim, with its number
VISUAL              — the chart, diagram or table that IS the evidence
ONE INSIGHT LINE    — what it means, once, in under 25 words
```

Why this shape and not another:

- Readers get through **20–28% of the words** on a page and the average visit
  runs under a minute; the dominant motion is the **layer cake** — jump
  headline to headline, and drop into body text only when a headline earns it
  ([NN/g eyetracking](https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content-discovered/)).
  A heading that names a topic spends the one thing a scanner reliably reads
  and returns nothing.
- A **sentence assertion over explanatory graphics** beat a phrase headline over
  a bullet list on comprehension, misconceptions, perceived cognitive load and
  delayed recall, across 110 engineering students
  ([Alley, Penn State](https://pure.psu.edu/en/publications/how-the-design-of-presentation-slides-affects-audience-comprehens/)).
  So the heading carries the claim and the figure carries the proof — never a
  bullet list that restates the figure in words.

### The rubric — score a page before publishing it

| Ref | Dimension | Holds (2) when | Fails (0) when |
|---|---|---|---|
| **P1** | Assertion headline | every heading states a claim | headings name topics |
| **P2** | Visual evidence | a figure under every claim | no chart on the page |
| **P3** | One insight | one takeaway line per visual, ≤ 25 words | a prose block |
| **P4** | Impact order | outcome + skill in the first screen | setup-first |
| **P5** | Scan cost | inside the body-word budget below | over it, or a paragraph over 80 |
| **P6** | Skill on display | the AI-system capability is named and scored | absent |
| **P7** | Honest number | baseline / denominator / caveat adjacent | bare numbers |

**P1–P4 outrank P5–P7.** Adding a chart that costs words is a good trade —
P2 gains two, P5 loses one. Cutting a caveat to save words is never a good
trade: it costs P7, and it costs the argument the site exists to make.

### The scan budget

Body words, front matter excluded. A warning, never a build failure — length is
a trade, and the right response to going over is usually to move mechanism down
a level, not to cut a fact.

| Page type | Budget | Why that number |
|---|---|---|
| `_projects/` | **1,800** | the 60–90 second scan; mechanism belongs on the deep page |
| `_practices/` | **2,200** | one pattern across three systems, each section a mini-case, plus an evidence table where every count carries its command |
| `_deep/` | **2,500** | the "in full" level — the page the other two link down to |
| `_articles/` | **1,800** | one result per article: the scan, then the evidence table |
| a standalone page | **800** | About and the like |

`_practices/production-scale.md` sits at 2,455 against 2,200 and is over on
purpose: the excess is its three-rung comparison table and its evidence
section, and both are the page.

### Articles — one result, its evidence, and what it shows

An article (`_articles/<slug>.md`, at `/articles/<slug>/`) has no spine label:
each H2 is the claim, measured whole at 4–16 words. Its front matter carries
what the layout prints and the lint checks:

| Field | Holds | Checked |
|---|---|---|
| `track`, `order` | which of the six tracks in `_data/tracks.yml`, and where in it | refs resolve |
| `projects`, `repos` | the case studies it draws on (may be empty) and the repos, from `_data/repos.yml` | refs resolve; a private repo is never linked |
| `tldr` | three questions a reader would ask, each answered in ≤ 30 words | count and length |
| `capabilities`, `shows` | the `_data/capabilities.yml` ids it evidences, and the one line of what it shows | refs resolve |
| `numbers` | every figure the page states: value, what it is out of, source file, caveat | each source exists in the sibling checkout; a body figure not listed warns |
| `media.hero` | ready, or a briefed placeholder with a fallback or none (D3) | kind, status, brief |
| `card` | the stat the cards print, and optionally the chart they draw | — |

A source whose file name would name a person or a third party the page keeps
anonymous is cited by glob (`transcript-rag-agent/.lavish/s30_*.html`); the lint
requires the glob to match exactly one file. Charts for articles come from
`scripts/make_charts.py`, stills and loops from `scripts/make_media.sh`, and
each spec or line there names where its number or frame came from.

### Order, always

1. **The outcome**, with its baseline and its caveat.
2. **The visual** that proves it.
3. **The mechanism** — how it was made to happen.
4. **The setup** — what had to exist first.

Never the reverse. A reader who leaves after the first screen must still have
the result, and must know which engineering skill produced it. Mechanism and
setup belong on the deep page when the case study runs long — moved, not cut.

### Banned heading forms

`Architecture` · `Cost` · `What it is` · `Problem` · `The build` · `Overview`
`Setup` · `Results` · `Background` · `Approach` — any noun that names a topic.

A spine heading keeps its stable label so the contract stays checkable, then
carries the claim after an em dash:

```markdown
## 5 · Guardrails & security — six layers, and a bug is still not a leak
## Gate & promote — significance, not a better number, decides
```

The label before ` — ` must match the spine exactly. The claim after it runs at
most **10 words**. `scripts/lint_case_study.py` fails the build on both.

An **H3** carries no spine label, so it is measured whole: it may name its
subject as long as it goes on to say something about it. `### Git` fails;
`### Git — a branch per change, and the message says why` passes. Anything
under three words is a topic label whatever it is called.

### One insight, not a bullet pile

A bullet list under a chart that restates the chart is the AI-slop signature.
One line. If a second line is genuinely needed, the chart is doing too much —
split it into two.

The one exception is a numbered `.slide` block on a case study, where three or
four **question-and-answer** bullets are the format: each bullet asks the thing
a reader would ask and answers it in a clause. They are not a summary of the
figure; they are the things the figure cannot say.

### Every figure is introduced before it is read

    <figure class="fig">
      <p class="fig-title">Figure · what this chart is</p>
      <div class="dia-frame">{% include diagrams/chart/name.svg %}</div>
      <figcaption><b>What it shows.</b> The detail, then the source.</figcaption>
    </figure>

The **title** names the figure — what it plots, on what, in mono uppercase at
`--t-2`. The **caption** under it states the takeaway first, then the source
path. They do different jobs: a scanner reads the title to decide whether the
chart is worth a look, and the caption to find out what they were meant to see.
`scripts/lint_case_study.py` fails the build on a figure with no title.

Inside a numbered `.slide` the title sits between the `h3` assertion and the
frame, so the reading order is claim → what the figure is → the figure → the
question-and-answer bullets.

The layout's `fig-agent.html`, `fig-topology.html` and `fig-loop.html` carry
their own titles, overridable per system with `architecture.fig_title`,
`production.fig_title` and `architecture.loop_fig_title`. The home row uses
`architecture.home_fig_title`.

**A `.slide` and a `.fig` are raw HTML blocks, so kramdown does not run inside
them.** Write `<code>x</code>`, never `` `x` `` — backticks render literally
there, and have shipped that way before.

### What counts as a visual

An inline `{% include diagrams/… %}` the author placed. The agent and topology
diagrams the layout injects through `fig-agent.html` / `fig-topology.html` do
not count toward P2 — they describe the system, they do not evidence a claim.
Charts live in `_includes/diagrams/chart/` and follow the `.dia` contract in
`DESIGN.md`: `currentColor`, the site's class vocabulary (`.tx`, `.tx.s`,
`.tx.k`, `.nd`, `.nd.hi`, `.bar`, `.ci`, `.pt`, `.ax`, `.gl`), a `<title>` in
every `<g>`, and an `aria-label` that describes the whole figure.

A system may override the figure the home page shows for it with
`architecture.home_diagram` — the home row is the scan layer, so a chart with a
number on it usually earns those 545 pixels more than a box-and-arrow of the
same stages does. The case study's §2 still renders `architecture.diagram`.

**Never draw a number that is not in a repo.** A chart with no committed source
is worse than no chart, because it looks like evidence.

---

## The checks that run

```bash
# the contract, across every published page
uv run --with pyyaml --no-project python scripts/lint_case_study.py --all --no-net

# one page, with its sibling repo's proof paths resolved
uv run --with pyyaml --no-project python scripts/lint_case_study.py \
    _projects/<slug>.md --repo ../<repo-dir>

# the build (no local Ruby toolchain — this runs in a container)
docker run --rm -e JEKYLL_NO_BUNDLER_REQUIRE=true -v "$PWD":/site -w /site \
    ghp-jekyll:local jekyll build -d /site/_probeout -q

# layout + axe + motion across 16 pages × 3 widths × 2 themes
node scripts/audit_pages.mjs http://127.0.0.1:8790

# the preview build: briefed media placeholders render, labelled (D3)
docker run --rm -e JEKYLL_NO_BUNDLER_REQUIRE=true -v "$PWD":/site -w /site \
    ghp-jekyll:local jekyll build --config _config.yml,_config.preview.yml -d /site/_probe_preview -q
```

CI runs the lint and the contrast audit on every pull request
(`.github/workflows/lint.yml`).

**The local build is not the Pages build.** `JEKYLL_NO_BUNDLER_REQUIRE=true` is
what makes the container build work without a Gemfile resolve, and it also
skips the `github-pages` plugin set. One plugin in that set matters here:
`jekyll-optional-front-matter` turns any loose `.md` with no front matter into
a rendered page, so a literal `{% ... %}` written as an example in a brief
builds clean locally and then fails the deploy. This file and `DESIGN.md` are
in `_config.yml`'s `exclude` for that reason, and the lint's `root docs:` check
holds the pairing so the deploy is not what finds it next time.

---

## Reviewing a page in the browser

`/review <page>` exports one built page to `_review/` with relative assets and
opens it in Lavish, so comments are pinned on the real page and the agent edits
the Markdown, SVG or CSS behind them, rebuilds, and the review window reloads.
The loop, the selector-to-source table and the close-out checks are in
`.agents/skills/review/SKILL.md`; the export is `scripts/review_page.py`.

## Where things live

| Path | What it is |
|---|---|
| `_projects/` | case studies · seven-section spine · `/production/`'s matrix reads their front matter |
| `_articles/` | one result each · six tracks · the home row, the index and the skills matrix read their front matter |
| `_practices/` | one pattern across all three systems · five-section spine |
| `_deep/<slug>/<name>.md` | one system's setup in full, at `/projects/<slug>/<name>/` · five-section spine |
| `_includes/diagrams/chart/` | evidence figures — the ones that satisfy P2 |
| `_includes/diagrams/{agent,topology,loop,runtime}/` | structural diagrams |
| `_data/rubric.yml` | the nine production dimensions, the status vocabulary, the rungs |
| `_data/work.yml` · `_data/home.yml` | the home bento's tiles, and the showreel slot and the four picked articles |
| `_data/tracks.yml` · `_data/capabilities.yml` · `_data/repos.yml` | the six tracks, the sixteen capabilities, and every repo with its visibility |
| `scripts/make_charts.py` · `scripts/make_media.sh` | the article charts and the site's stills and loops, each naming its source |
| `scripts/lint_case_study.py` | the contract, executable |
| `DESIGN.md` | the visual brief and the never-list |
| `.lavish/sNN_*.html` | the review artifact written before each change |

Seven `_projects/` pages carry `published: false` (decision D4a — the site shows
only the four systems deployed to AWS, paused since 12 Oct 2026 to save cost, or on
a public benchmark; DABstep Loop came off on 2026-09-26, with its deep page). They do not render and the lint skips
them; do not spend rubric work on them without changing that decision first.

---

## Voice

Write like an engineer explaining to another engineer. British/Australian
spelling. No "seamless", "robust", "cutting-edge", "leverage". Inline `code`
for paths, identifiers and commands. Every claim carries the path it came from,
and a smaller true number always beats a bigger unverified one.
