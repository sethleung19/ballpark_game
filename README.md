# Number Line

A daily guessing game: place a fact on a number line between two others. Everyone gets the same five rounds each day, and a new set starts at midnight Eastern.

**Play:** https://sethleung19.github.io/numberline_game/ (served by GitHub Pages from `index.html` on `main`)

## How the builds fit together

| Build | Where | `DAILY` | Who sees it |
|---|---|---|---|
| Test | Private Claude artifact, `number-line-test.html` in the project files | `false`: new random set every play | Seth only |
| Daily | Public Claude artifact, and `index.html` in this repo (GitHub Pages) | `true`: one set per day | Everyone |

The two builds are the same file except for one line, `const DAILY=...;`.

## Promoting test changes to the public game

1. Make and try changes in the test build.
2. When they're good, ask Claude to "promote the test build".
3. Claude runs `scripts/promote.sh number-line-test.html index.html`, which copies the test build and flips it to `DAILY=true`, then updates the public artifact and commits `index.html` to `main`.
4. GitHub Pages redeploys within a minute or two of the push.

Fact bank sources and check logs live in `facts/`, `factcheck-log.tsv`, `relabel.tsv` and `factcheck-relabel.tsv`.
