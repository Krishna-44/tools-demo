# tools-demo

Live demo pages for three audit tools, published with GitHub Pages:

**→ https://krishna-44.github.io/tools-demo/**

| | What it does | Source |
|---|---|---|
| **ClauseLedger** | Audits invoices against the contract that governs them | [clauseledger](https://github.com/Krishna-44/clauseledger) |
| **Renewal Radar** | Works renewal deadlines backwards through notice transit and internal approval | [renewal-radar](https://github.com/Krishna-44/renewal-radar) |
| **RxAudit** | Pharmaceutical purchase-invoice audit against the MRP/PTR/PTS ladder | [rxaudit](https://github.com/Krishna-44/rxaudit) |

---

## The pages are generated, not written

Every report here is the **unedited output of its tool** running against its own
bundled sample. None of it is a mock-up, and none of it is maintained by hand —
which is the point. A demo page that is written separately from the code starts
drifting from it the same week.

```bash
./build.sh
```

That re-runs all three tools and overwrites the HTML. If a rule changes and the
numbers move, the pages move with them.

By default `build.sh` expects the three repositories to sit alongside this one:

```
Projects/
├── clauseledger/
├── renewal-radar/
├── rxaudit/
└── tools-demo/      ← here
```

It uses each repository's `.venv` if present and falls back to whatever is on
`PATH`. Point it elsewhere with `TOOLS_ROOT=/path/to/repos ./build.sh`.

---

## Why these pages are static

Renewal Radar and RxAudit are command-line tools that emit self-contained HTML,
so they publish cleanly to a static host.

ClauseLedger also ships a web UI, and that one **cannot** run here — it needs a
Python process. The page served on this site is its dispute-pack output. To use
the interactive version:

```bash
git clone https://github.com/Krishna-44/clauseledger.git
cd clauseledger && pip install -e ".[dev]"
clauseledger serve    # → http://127.0.0.1:8077
```

---

## Honest note on the numbers

Every figure on these pages comes from **synthetic sample data**. The contracts,
invoices, product masters and supplier terms are invented, and the ladder, tax
and ceiling values in the pharmaceutical sample are illustrative rather than
current.

Each source repository pins its headline figures in its own test suite, so a
change that moves them fails the build rather than quietly updating the
marketing.

## Licence

MIT
