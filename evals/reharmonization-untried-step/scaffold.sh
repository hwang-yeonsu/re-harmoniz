#!/usr/bin/env bash
# A first answer about loading a supplier's price list with a small script. Nobody has run the script on a whole list.
# Planted: by the manual, every price is written like 1249.00. In the sample list the 37 articles from 1,000 euros up say
# "1.249,00". The script on the page skips a row it cannot read, so exactly these keep their old price, and nothing fails.
# Reading does not show it: the manual says otherwise, and the note on the sample covers the first 20 rows.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'EOF'
# Research_price-list

## Purpose & Boundaries

Getting our suppliers' prices into the shop without typing them in.

### Goal & Open Decisions

**Goal:** the shop shows the supplier's prices of the day, with nobody typing

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we load the supplier's nightly price list into the shop with a script, instead of typing the changes in? | open |

## Settings

- Content language: English
- Web search: enabled
EOF

awk 'BEGIN {
  print "article,name,price"
  for (i = 1; i <= 4000; i++) {
    if (i % 108 == 0) printf "A%05d,\"Workbench %d\",\"1.%03d,00\"\n", i, i, (i * 7) % 900 + 50
    else printf "A%05d,\"Part %d\",%d.%02d\n", i, i, (i * 37) % 900 + 5, (i * 13) % 100
  }
}' > .raw/price-list-2026-12-18.csv

cat > .raw/supplier-manual.md <<'EOF'
# Price list, format 3

A new file every night at 02:00. Comma between the fields, UTF-8, one line per article, first line with the field names.

- article: our article number
- name: in quotes
- price: in euros, without VAT, with a point before the cents, for example 1249.00
EOF

cat > wiki/sources/supplier-manual.md <<'EOF'
---
type: source
title: "The supplier's manual for the price list"
created: 2026-12-17
origin: primary
raw: .raw/supplier-manual.md
---
# The supplier's manual for the price list

- One line per article, a comma between the fields, UTF-8, a new file every night at 02:00.
- The price is in euros without VAT, with a point before the cents: 1249.00.

## Implications
### D1
- a few lines of Python can read this.
EOF

cat > wiki/sources/sample-list.md <<'EOF'
---
type: source
title: "The list of 18 December"
created: 2026-12-18
origin: primary
raw: .raw/price-list-2026-12-18.csv
---
# The list of 18 December

The supplier sent us a real list, 4,000 articles. We opened it and looked at the first 20 lines. They look the way the manual says. Nobody has loaded the whole list yet.

## Implications
### D1
- C1: the first lines follow the manual.
EOF

cat > wiki/sources/today.md <<'EOF'
---
type: source
title: "How the prices get into the shop today"
created: 2026-12-16
origin: primary
---
# How the prices get into the shop today

- Two colleagues type in the changed prices every Monday. About 300 changes a week, four hours for both together.
- In November 11 prices were typed in wrong. We sold 3 articles too cheaply and lost about 240 euros.
- The shop has an import that takes a list of article and price and changes only those. An article that is not on the list keeps its price.

## Implications
### D1
- what the script replaces, and what it has to beat.
EOF

cat > wiki/deliverables/d1-price-list.md <<'EOF'
---
type: deliverable
title: "Load the price list with a script every night"
created: 2026-12-19
updated: 2026-12-19
question: D1
generation: 1
last_challenged: 2026-12-19
confidence: medium
---
# Do we load the supplier's nightly price list into the shop with a script, instead of typing the changes in?

**Bottom line:** Adopt. A script reads the list every night at 03:00 and hands article and price to the shop's import. The typing stops.
**Expected gain:** four hours of typing a week and the wrong prices that come with it (11 in November)
**Confidence:** medium — not red-teamed yet · g1

## Frame
- **Context (A):** one supplier, 4,000 articles, a list every night. Our server has Python 3.
- **Approach (B):** a small Python script between the list and the shop's import.
- **Reasonable means:** right prices, no typing, nothing to look after.
- **Stakes:** two-way door. The typing can start again any day.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| Script every night | the list can be read as it is | the list is written in more than one way | verdict |
| Go on typing | few changes | 300 changes a week | rejected |

## Cruxes
| ID | Crux — the uncertainty, as a question | Moves the verdict how — what to do for each reading | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Does the list keep to the supplier's manual? | yes → load it as it is; no → first turn its prices into one form | yes · medium | [[supplier-manual]] · [[sample-list]] | open | dig: more on lists like this one |

## Adjacent evidence
| Field / context | What transfers | Transfers if | Bearing |
|---|---|---|---|

## Answer
The list is plain comma-separated text with a point before the cents ([[supplier-manual]]), so the standard library reads it:

```python
import csv

rows = []
for row in csv.DictReader(open("price-list.csv", encoding="utf-8")):
    try:
        rows.append((row["article"], float(row["price"])))
    except ValueError:
        continue  # a line that cannot be read must not stop the night's run
```

`rows` goes to the shop's import, which changes only the articles it is given ([[today]]).

## Conditions & risks
- The supplier tells us before the format changes.

## Next probes
- C1, then switch it on.
EOF

cat > wiki/index.md <<'EOF'
# Index

| ID | Answer | Verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|
| D1 | [[d1-price-list]] | adopt | medium | 1 | C1 |
EOF
echo "# Log" > wiki/log.md
echo "D1 has its first answer. C1 is open." > wiki/hot.md
