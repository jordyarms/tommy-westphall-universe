# Tommy Westphall universe: crossover graph (westphall-dfcc58d)

**Status: request for comments.** A first public draft, open to challenge: see [Request for comments](#request-for-comments) to correct it, add to it or settle its open questions.

Free to use, share and build on under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

*St. Elsewhere* ended in 1988 with a boy, Tommy Westphall, gazing into a snow globe that holds the hospital: the
whole series, it seems, was his imagining. Its characters had crossed over into other shows, and those shows into
others again, so all of them are in the snow globe too. This is that web as data: which films and television
shows are linked, through crossovers, spin-offs and shared characters, brands and places, with the evidence for
every link and how it was read. Every claim points back to where it can be checked.

## Thanks

Keith Gow and Ash Crowe charted this universe long before this graph. Their master list and crossover grid at
[thetommywestphall.wordpress.com](https://thetommywestphall.wordpress.com/the-master-list/) showed that the
Westphall universe could be worked out show by show and drawn as one connected map. This graph follows their lead,
and their 2015 list and 2016 crossover key are among its sources. Their research is credited claim by claim. Their
own words are not copied here, so read the lists themselves at their site.

The contributors to the [Tommy Westphall Universe wiki](https://tommywestphall.fandom.com) wrote most of what this
graph rests on, connection by connection. Thanks also to Wikidata and TVmaze, whose open data puts each work and
episode in its place.

## Request for comments

This is the first public draft of the data, put out to be argued with. Every link carries its evidence, and every
one is open to challenge. Three kinds of comment help most, each with its own form under
[Issues](https://github.com/jordyarms/tommy-westphall-universe/issues/new/choose):

- **A correction**: a link, appearance, sequel or Wikidata match that is wrong, or right but described wrongly.
  Give its id from the CSV files and, if you can, a page or clip that shows it.
- **A missing connection**: two works the sources link that this graph does not, with where it is said.
- **An answer to an open question** below.

Accepted corrections become reviews, logged by GitHub handle, and each new release says how many it applied
(`reviews.csv`). Nothing is confirmed by a person yet, so every review counts.

### Open questions

1. **One number.** Which preset should stand as the size of the Westphall universe: strict, intended or inclusive?
   And should it count links between works, or the works themselves?
2. **Where the presets draw their lines.** Historical and legendary figures, real people as themselves and an actor
   in another role count only in inclusive; mentions, props and footage count in intended, and strict keeps
   fictional characters in character. Are those the right lines?
3. **One character, two homes.** The Punisher, James Bond, M, Moseby, Howard Sprague and Steve McGarrett each have
   different home works in different sources. One character each, or several?
4. **Makers are not connectors.** Lists of works by one author or studio (Shakespeare, Spielberg, Disney's
   live-action films) are kept for analysis and make no link (mode `author`). Agreed?
5. **Disputed and "non-Westphall" claims.** Connections the wiki marks as disputed or outside the universe stay in
   inclusive, flagged `disputed` or `outside`. Keep them there, or drop them?
6. **Wikidata alone.** Wikidata records 546 sequels, prequels and spin-offs that no source states
   (`wikidata-lineage-leads.csv`). They make no links. Should Wikidata alone ever be enough?
7. **Unmatched works.** 896 works still need a person to check their Wikidata item
   (`wikidata-review-queue.csv`). Which do you know?

## Using this repository

This repository holds the data only, one commit and tag per release; the tag is the release name, and
`VERSION.json` gives the build's commit and every file's sha256. To use it in another project, add it as a git
submodule and pin a release:

```
git submodule add https://github.com/jordyarms/tommy-westphall-universe.git data/westphall
git -C data/westphall checkout westphall-dfcc58d
```

The tables are UTF-8 CSV with a header row; lists inside a cell are joined with `;`. Start with `links.csv` (one
row per link between two works, with the presets it belongs to) and `works.csv`; `appearances.csv`, `lineage.csv`
and `claims.csv` hold the evidence behind each link. Whatever you build from it, credit the sources and share it
under the same licence: see Licence below.

## Downloads

The same data as databases, attached to the [GitHub release](https://github.com/jordyarms/tommy-westphall-universe/releases/tag/westphall-dfcc58d) of each tag rather than kept
in git:

- [`westphall-dfcc58d.sqlite.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-dfcc58d/westphall-dfcc58d.sqlite.gz) (6.0 MB), sha256 `ccc88e49ab6a8927f330c5e071df0b936bfeb7ff3f05eaa540f5cff354bdb50b`
- [`westphall-dfcc58d.rl.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-dfcc58d/westphall-dfcc58d.rl.gz) (4.1 MB), sha256 `a2e763e8c6ede3af7284baa5c07261ff90bb2ab7a0d2e65f0f78ced6a16ba4fa`

The SQLite file has every table, typed, with `id` as the key, indexes on the joining columns, the views
`strict_links` and `intended_links`, and a `release` table with the release's name, commit, licence and
provenance. The Relate file is the release as a graph (works, connectors, appearances, episodes and links) for
openCypher queries with [Relate](https://relatedb.ai): `gunzip` it and run `relate query "MATCH (w:Work) RETURN
count(w)" -d westphall-dfcc58d.rl`.

## Files

| File | Rows |
|---|---|
| `links.csv` | 55,051 |
| `works.csv` | 4,758 |
| `not-works.csv` | 40 |
| `connectors.csv` | 3,587 |
| `appearances.csv` | 10,382 |
| `episodes.csv` | 2,004 |
| `lineage.csv` | 2,508 |
| `claims.csv` | 10,909 |
| `asserts.csv` | 19,443 |
| `sources.csv` | 7 |
| `wikidata-review-queue.csv` | 896 |
| `wikidata-lineage-leads.csv` | 546 |
| `reviews.csv` | 0 |
| `prov.jsonld` | |
| `profiles.json` | |

`profiles.json` holds the presets. Every link in `links.csv` carries the properties they filter on, so a reader can
make their own: `kind` (character, brand, place, object, footage, other, lineage, noncontiguous), `modes` (how the
connector appears in each work: in_character, mentioned, prop_or_logo, stock_footage, same_actor...), `role_kinds`
(fictional, historical, legendary, generic, self...), `intents`, `disputed`, `outside` (a claim from a
"non-Westphall" section) and `methods` (script, model, reading). `in_strict` and `in_intended` say which presets
accept the link; `inclusive` is every row. An appearance with mode `author` (in `appearances.csv`: the wiki's lists
of works by one author, such as Shakespeare or Spielberg) is kept for analysis and never makes a link.

- **strict**: fictional characters appearing in character, and lineage within one continuity.
- **intended**: what the makers meant to connect, whatever the connector.
- **inclusive**: everything, including historical figures, people as themselves, mentions and remakes.

Lists are joined with `;`. Ids are stable from build to build: works by wiki page (`w…`) or by name (`u…`); facts
(`a…` appearances, `l…` lineage) from what they identify.

## How it was made, and how good it is

Claims were taken from the sources by script and by a self-hosted model (qwen3:30b-a3b), and the doubtful ones read
by Claude (claude-opus-5-5); `methods` and `asserts.csv` say which, per fact. Works are matched to Wikidata by
title, type and year (`wikidata_status`: `auto` is a machine match no person has confirmed yet).

Accuracy on random samples of 100 links, read against the sources (build 4980242, before the fixes those samples
led to): strict 95 of 100 right (95% interval 89% to 98%), intended 98 of 99 (94% to 100%), and intended links that
rest on the model's reading alone 97 of 100 (92% to 99%). On build 1c14733, inclusive 91 of 97 (87% to 97%).

Nothing here is confirmed by a person yet (`status` unconfirmed). Corrections are welcome. `wikidata-review-queue.csv`
lists the works whose Wikidata item needs a person's check, and `wikidata-lineage-leads.csv` the sequels, prequels and
spin-offs Wikidata has that the sources do not state.

## Licence

Use it, share it, change it and build on it, for any purpose, commercial or not. Two conditions come with it, both
from [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): credit the sources (the list below, or NOTICE, does it), and
share what you make from it under the same licence. The share-alike is the wiki's: this data quotes the wiki
sentence each of its claims was read from, so a reader can see how every connection is made.

`LICENSE` is the licence in full; `NOTICE` is the attribution and the changes made, ready to copy.

## Sources

- **Tommy Westphall Universe wiki (Fandom)** (Fandom contributors), https://tommywestphall.fandom.com: [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). Used for claims read from page text; page titles.
- **Gow and Crowe crossover grid key, 2016** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for claims read from the 2016 crossover grid key.
- **Gow and Crowe show list, 2015** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for which shows the 2015 list names.
- **Gow and Crowe show list, 2016** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for which shows the 2016 list names.
- **IMDb** (IMDb.com, Inc.), https://www.imdb.com: [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/). Used for work and episode ids only, for links back to IMDb (matched by title, year, season and number; no IMDb data is included).
- **TVmaze** (TVmaze contributors), https://www.tvmaze.com: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Used for episode titles, seasons, numbers and ids where Wikidata names no fitting episode.
- **Wikidata** (Wikidata contributors), https://www.wikidata.org: [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Used for item ids, labels, types, years and external ids of works.

Each claim in `claims.csv` links to the wiki page at the revision it was read from, whose history lists its
authors, or to the Gow and Crowe page it came from. Episode details that Wikidata lacks come from TVmaze;
`episode_source` says which. IMDb ids are links back to IMDb, matched with IMDb's non-commercial datasets; no other
IMDb data is included.

## Provenance

`prov.jsonld` is a W3C PROV-O document (JSON-LD) of how this release came to be: the sources as captured, every step
that made data, and who or what did it. A step records the commit its output was recorded in, the sha256 of its
code and outputs as released, and for a model step the model's
digest, the prompt's sha256, the model options (temperature 0, fixed seed), the sha256 of its results and the workbench
queue jobs that ran it. Rows name their step: `generated_by` in `claims.csv` and `asserts.csv`, `role_kind_by` in
`connectors.csv`, `wikidata_by` in `works.csv`. A fact in `asserts.csv` can have two steps behind it: the claim's
(who found the claim) and its own (who read the fact from it).

`reviews.csv` is the log of people's reviews the build applied, reviewers by handle only. `croissant.json` describes the
files for dataset catalogues and tools (Croissant 1.0). `VERSION.json` gives the commit and every file's sha256.
