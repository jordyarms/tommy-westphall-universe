# Tommy Westphall universe: crossover graph (westphall-08aa93b)

**Status: request for comments.** A first public draft, open to challenge. Does it serve your purposes? See [Request for comments](#request-for-comments).

Free to use, share and build on under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

*St. Elsewhere* ended in 1988 with a boy, Tommy Westphall, gazing into a snow globe that holds the hospital: the
whole series, it seems, was his imagining. Its characters had crossed over into other shows, and those shows into
others again, so all of them are in the snow globe too. This is that web as data: which films and television
shows are linked, through crossovers, spin-offs and shared characters, brands and places, with the evidence for
every link and how it was read. Every claim points back to where it can be checked.

The data does not say where the universe ends. Which works belong, and which kinds of connection count, is for
whoever uses it to decide: every link carries the properties to decide with, so you can draw your own graph.

## Thanks

This data rests above all on the community of the [Tommy Westphall Universe wiki](https://tommywestphall.fandom.com)
on Fandom. Its editors have traced these connections one by one, episode by episode, and worked out together how
to tell them apart: a crossover from a passing reference, a link that keeps two continuities from one that does
not, a connection shown on screen from one that is only hoped for. Nearly every claim here comes from their pages,
and each links back to the revision it was read from, whose history names its authors. This first draft does not
yet follow the community's own structure everywhere, and we will do our best to bring it into line: its
[Manual of Style](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style) and its
[types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections).

Keith Gow and Ash Crowe charted this universe long before this graph. Their master list and crossover grid at
[thetommywestphall.wordpress.com](https://thetommywestphall.wordpress.com/the-master-list/) showed that the
Westphall universe could be worked out show by show and drawn as one connected map, and the wiki's
[rules for the Tommy Westphall Universe](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe)
are theirs. Their 2015 list and 2016 crossover key are among this graph's sources, credited claim by claim. Their
own words are not copied here, so read the lists themselves at their site.

Thanks also to Wikidata and TVmaze, whose open data puts each work and episode in its place.

## Request for comments

The question under all of this is simple: **does it serve your purposes?** Whether you study television, draw maps
of fictional worlds, write about crossovers, or keep one of the sources this rests on, say what works, what is
missing and what gets in your way. Comments are most useful on three things, each with a form under
[Issues](https://github.com/jordyarms/tommy-westphall-universe/issues/new/choose).

### 1. The schema and the ontology

Are these the right things, and the right relations between them?

- A **work** is a film or a series (`works.csv`), with its Wikidata and IMDb ids where known.
- A **connector** is what can turn up in more than one work: a character, brand, place, object or piece of footage
  (`connectors.csv`). Its `role_kind` says what sort of role it is: fictional, historical, legendary, generic, a
  real person as themselves.
- An **appearance** is a connector in a work (`appearances.csv`): how it appears (`mode`: in character, mentioned,
  a prop or logo, footage, the same actor), whether the work is its home (`role`), and the episode.
- **Lineage** is a sequel, prequel, spin-off, revival or franchise tie between two works (`lineage.csv`).
- A **claim** is one statement in a source (`claims.csv`); `asserts.csv` says which appearances and lineage each
  claim supports, and how it was read.
- A **link** joins two works through a connector in both, or through lineage (`links.csv`). Links are derived,
  never entered by hand, and carry the properties to filter them by. The example filters in `profiles.json`
  (strict, intended, inclusive) are only that: where the universe ends is for each reader to decide.

The wiki's community already has a structure for this, in its
[types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections) (parents,
spin-offs, franchise and other contiguous connections, brand connections, other connections, and the problematic
ones: noncontiguous, unsubstantiated and disputed, plus continuity complications) and in the
[rules](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe) by Gow and Crowe
(which kinds of work, people, places, products and footage count). We will do our best to realign the data with it,
so that each of those distinctions is a property you can filter on. Where it falls short of that, say so.

Questions already raised: whether one character with different home works in different sources (The Punisher,
James Bond, M, Moseby, Howard Sprague, Steve McGarrett) is one connector or several; how the people who made works
(an author's or a studio's list) should be recorded (here they make no link: mode `author`); and which properties a
work needs to be filtered by kind (a television film, a theatrical film, a miniseries, an animated or anthology
series).

### 2. The correctness of the data

Is it right? A link, appearance, sequel or Wikidata match may be wrong, or right but described wrongly; two works the
sources connect may be missing. Give ids from the CSV files where you can, and a page or clip that shows it.
Accepted corrections become reviews, logged by GitHub handle, and each release says how many it applied
(`reviews.csv`). Nothing is confirmed by a person yet, so every review counts.

Two lists wait for people in particular: 896 works whose Wikidata item needs a check
(`wikidata-review-queue.csv`), and 546 sequels, prequels and spin-offs that Wikidata records but no source
states (`wikidata-lineage-leads.csv`), which make no links. And are connections the wiki marks as disputed,
unsubstantiated or "non-Westphall" flagged clearly enough to keep or leave out as you choose?

### 3. Properties to add or take away

What would make it more useful, and what is noise? Each link already carries its kind, modes, role kinds, intents,
sources, support and which work came first; episodes carry air dates; works carry years. Candidates not here yet
include each work's network or channel, country, genre and creators, and the performer behind each appearance (now
only in `asserts.csv`). Say which you would use, and for what.

## Using this repository

This repository holds the data only, one commit and tag per release; the tag is the release name, and
`VERSION.json` gives the build's commit and every file's sha256. To use it in another project, add it as a git
submodule and pin a release:

```
git submodule add https://github.com/jordyarms/tommy-westphall-universe.git data/westphall
git -C data/westphall checkout westphall-08aa93b
```

The tables are UTF-8 CSV with a header row; lists inside a cell are joined with `;`. Start with `links.csv` (one
row per link between two works, with the presets it belongs to) and `works.csv`; `appearances.csv`, `lineage.csv`
and `claims.csv` hold the evidence behind each link. Whatever you build from it, credit the sources and share it
under the same licence: see Licence below.

## Downloads

The same data as databases, attached to the [GitHub release](https://github.com/jordyarms/tommy-westphall-universe/releases/tag/westphall-08aa93b) of each tag rather than kept
in git:

- [`westphall-08aa93b.sqlite.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-08aa93b/westphall-08aa93b.sqlite.gz) (6.0 MB), sha256 `95d4c85d6fac64ad310e244d8e201e3a54306b65e37b17ee37dd45f204383400`
- [`westphall-08aa93b.rl.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-08aa93b/westphall-08aa93b.rl.gz) (4.1 MB), sha256 `02e4ff23888e59220f2767b4b3251195891289729421f2949def06a541d1b0cd`

The SQLite file has every table, typed, with `id` as the key, indexes on the joining columns, the views
`strict_links` and `intended_links`, and a `release` table with the release's name, commit, licence and
provenance. The Relate file is the release as a graph (works, connectors, appearances, episodes and links) for
openCypher queries with [Relate](https://relatedb.ai): `gunzip` it and run `relate query "MATCH (w:Work) RETURN
count(w)" -d westphall-08aa93b.rl`.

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

Every link in `links.csv` carries the properties to filter on: `kind` (character, brand, place, object, footage, other, lineage, noncontiguous), `modes` (how the
connector appears in each work: in_character, mentioned, prop_or_logo, stock_footage, same_actor...), `role_kinds`
(fictional, historical, legendary, generic, self...), `intents`, `disputed`, `outside` (a claim from a
"non-Westphall" section) and `methods` (script, model, reading). An appearance with mode `author` (in `appearances.csv`: the wiki's lists
of works by one author, such as Shakespeare or Spielberg) is kept for analysis and never makes a link.

`profiles.json` holds three example filters over those properties, as starting points rather than a ruling on what
belongs; `in_strict` and `in_intended` mark the links the first two keep.

- **strict**: fictional characters appearing in character, and lineage within one continuity.
- **intended**: what the makers meant to connect, whatever the connector.
- **inclusive**: no filter: every link, including historical figures, people as themselves, mentions and remakes.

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

## April 2

Tommy Westphall, the boy whose snow globe holds this whole universe, is autistic. This data is meant, in the end,
to help promote World Autism Awareness Day, held every year on April 2.
