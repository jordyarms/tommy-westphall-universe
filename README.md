# Tommy Westphall universe: crossover graph (westphall-f52229c)

**Status: request for comments.** A second public draft, on a new model, open to challenge. Does it serve your
purposes? See [Request for comments](#request-for-comments).

Free to use, share and build on under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

*St. Elsewhere* ended in 1988 with a boy, Tommy Westphall, gazing into a snow globe that holds the hospital: the
whole series, it seems, was his imagining. Its characters had crossed over into other shows, and those shows into
others again, so all of them are in the snow globe too. This is that web as data: the films and television shows,
the characters, places, brands and other things that turn up in more than one of them, every time one turns up
somewhere, and the claims that say so. Every claim points back to where it can be checked.

The data does not say where the universe ends. Which works belong, and which kinds of connection count, is for
whoever uses it to decide: everything carries the labels and properties to decide with, so you can draw your own
graph.

## Thanks

This data rests above all on the community of the [Tommy Westphall Universe wiki](https://tommywestphall.fandom.com)
on Fandom. Its editors have traced these connections one by one, episode by episode, and worked out together how
to tell them apart: a crossover from a passing reference, a link that keeps two continuities from one that does
not, a connection shown on screen from one that is only hoped for. Nearly every claim here comes from their pages,
and each links back to the revision it was read from, whose history names its authors. We will keep doing our best
to follow the community's own structure: its
[Manual of Style](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style) and its
[types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections).

Keith Gow and Ash Crowe charted this universe long before this graph. Their master list and crossover grid at
[thetommywestphall.wordpress.com](https://thetommywestphall.wordpress.com/the-master-list/) showed that the
Westphall universe could be worked out show by show and drawn as one connected map, and the wiki's
[rules for the Tommy Westphall Universe](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe)
are theirs. Their 2016 crossover key is among this graph's sources, credited claim by claim. Their own words are
not copied here, so read the lists themselves at their site.

Thanks also to Wikidata and TVmaze, whose open data puts each work and episode in its place.

## The Westphall communities

The universe is worked out in the open, by its communities. To add a connection, question one or just follow along:

- [Tommy Westphall Universe wiki](https://tommywestphall.fandom.com) on Fandom, where these connections are recorded
- [r/tommywestphall](https://www.reddit.com/r/tommywestphall/) on Reddit

## The model

The data is a graph. Open [`model.arrows.json`](model.arrows.json) in [arrows.app](https://arrows.app) to see it,
rearrange it and annotate it when you comment: every node type, relationship and property is there, each property
with its type and meaning.

The shape at its centre is a stepping stone. A **figment** (a character, place, brand, object, concept, event or a
whole universe) is what can turn up in more than one work. Each time it turns up is an **occurrence**, contained in
the work, or in the episode where it happens, and presenting the figment. Two works are connected when the same
figment occurs in both, or occurs in one and comes from the other:

```
(:Work)-[:HAS_PART]->(:Episode)-[:CONTAINS]->(:Occurrence)-[:PRESENTS]->(:Figment)<-[:ORIGINATES]-(:Work)
```

- **Work** (`nodes/work.csv`, 4,758): a film or a series. Its labels say what kind: `:Film`, `:TVFilm`,
  `:ShortFilm`, `:DirectToVideo`, `:Series`, `:Miniseries`, `:WebSeries`, `:TVSpecial`. `urns` holds its ids in
  other systems (Wikidata, IMDb, TMDB, TVmaze).
- **Episode** (`nodes/episode.csv`, 1,997): a part of a work (`HAS_PART`), with season, number and air date.
- **Figment** (`nodes/figment.csv`, 3,925): `:Character`, `:Person`, `:Place`, `:Organization`, `:Brand`,
  `:Object`, `:ConceptDesign` (a design such as a ship, seen outside its universe), `:Event`, `:Concept` (a story,
  a language, a line, an idea), or `:Universe`. Fiction is the norm: real things carry `:Nonfiction`. A work
  `ORIGINATES` the figments that come from it.
- **Occurrence** (`nodes/occurrence.csv`, 11,519): one figment in one work or episode. Its labels say how:
  `:Appearance`, `:Mention`, `:Prop` (a prop or logo), `:Footage`, `:Performance` (the same actor in another role),
  `:Carried` (a universe carried on into a sequel, spin-off or adaptation, with the source's word for it in
  `derivation`). The labels say how a figment occurs away from home: in its own home work an occurrence is an
  `:Appearance`, and the claim's `mode` on `ASSERTS` keeps how the source put it.
- **Universe** figments are drawn from lineage: a work and the sequels, prequels and spin-offs the sources say came
  from it share its universe, and a work can be home to more than one (*Alien vs. Predator*). A universe is named
  after the work or works it began with; where more than three tie, after the one the sources tie the rest to, and
  a count.
- **Claim** (`nodes/claim.csv`, 11,754): one statement in a source, `FROM` that **Source**, that `ASSERTS`
  occurrences. Each claim is `MADE_BY` the **Steps** that took it from the text (`stage` extraction) and read what
  it asserts (`stage` reading). Every step is `RECORDED_IN` this **Release**. A claim may `CONTEST` another.
  A person's review is a `:Claim:Review`.
- **Question** (`nodes/question.csv`, 1,052): what the data cannot settle yet, `RAISED_ON` the work,
  occurrence or figment it is about. A claim that settles one `ANSWERS` it.

No property holds an id of ours except a node's own `urn`; ids in other systems are URNs (`urn:wikidata:Q…`,
`urn:imdb:tt…`).

### Asking it questions

Load the graph (see Downloads) and ask in openCypher. Which works does Norm Peterson connect, and which is his home?

```
MATCH (f:Figment {name:'Norm Peterson'})
OPTIONAL MATCH (h:Work)-[:ORIGINATES]->(f)
MATCH (f)<-[:PRESENTS]-(:Occurrence)<-[:CONTAINS]-(c)
OPTIONAL MATCH (w:Work)-[:HAS_PART]->(c)
RETURN collect(DISTINCT h.title) AS home, collect(DISTINCT coalesce(w.title, c.title)) AS works
```

A shortest chain from *Breaking Bad* to *St. Elsewhere*, leaving out brands and footage:

```
MATCH p = SHORTEST 1 (:Work {title:'Breaking Bad'})
  ((x)-[:HAS_PART|CONTAINS|PRESENTS|ORIGINATES]-(y:!Brand&!Footage))+
  (:Work {title:'St. Elsewhere'})
RETURN [n IN nodes(p) WHERE n:Work OR n:Figment | coalesce(n.title, n.name)] AS steps
```

There are often several chains of the same length, and `SHORTEST 1` returns one of them; `ALL SHORTEST` returns
them all.

## Request for comments

The question under all of this is simple: **does it serve your purposes?** Whether you study television, draw maps
of fictional worlds, write about crossovers, or keep one of the sources this rests on, say what works, what is
missing and what gets in your way. Comments are most useful on three things, with forms under
[Issues](https://github.com/jordyarms/tommy-westphall-universe/issues/new/choose).

### 1. The model

Are these the right things, and the right relations between them? Are the labels the right categories to filter
by? Questions already raised: whether one character with different home works in different sources (The Punisher,
James Bond, M, Moseby, Howard Sprague, Steve McGarrett) is one figment or several; whether a work's traits
(animated, anthology, reality, sketch comedy) should be labels; and how a universe that only a source names (the
Marvel Cinematic Universe, the ABC soap opera universe) should sit beside the universes drawn from lineage.

### 2. The correctness of the data

Is it right? An occurrence, an episode, a universe or a Wikidata match may be wrong, or right but described wrongly;
two works the sources connect may be missing. Give the `urn` where you can, and a page or clip that shows it.
Accepted corrections become reviews, logged by GitHub handle. Nothing is confirmed by a person yet, so every review
counts.

1,052 questions wait for people: 866 on wikidata match; 181 on what connects; 5 on what figment. Each has a `urn`; answer one with the
*Answer a question* form.

### 3. Properties to add or take away

What would make it more useful, and what is noise? Candidates not here yet include each work's network or channel,
country, genre and creators. Say which you would use, and for what.

## What changed since the first draft

The first draft (westphall-511d3d2) was a set of tables built around links between works. This one is a graph built
around figments, and the change breaks compatibility:

- Connectors are now **figments**, with stacked labels for their kind; their appearances are now **occurrences**,
  contained in an episode where the claim names one.
- Sequels, prequels, spin-offs and franchises are now **universes**: figments the works share. Remakes and reboots
  carry the original's universe as an adaptation (`derivation`).
- `links.csv` is gone: a link is a path through a figment, so ask the graph for it. Nothing derivable is stored.
- Wikidata's lineage leads are now claims from Wikidata, nothing in them confirmed by another source. The review queue
  is now questions. `wiki-differences.csv` and the Wikidata comparisons are gone: they were process, and stale as soon
  as either side changed.
- Performers are not recorded: a role played by an actor is not what the graph is for. Where a source names an actor,
  director or writer in place of a figment, the role it names is the figment; where it names none, the claim's
  other figments carry the connection, and the name is not recorded. A real person who turns up as themselves is a
  `:Person` figment.

`report.json` says what the conversion merged, left out and asked, with a reason for each.

## Using this repository

This repository holds the data only, one commit and tag per release; the tag is the release name, and
`VERSION.json` gives the build's commit and every file's sha256. To use it in another project, add it as a git
submodule and pin a release:

```
git submodule add https://github.com/jordyarms/tommy-westphall-universe.git data/westphall
git -C data/westphall checkout westphall-f52229c
```

`nodes/` holds one UTF-8 CSV per kind of node and `edges/` one per kind of relationship, in the bulk-import form
graph databases share: a node's `urn:ID` and stacked `:LABEL`s (joined with `;`), a relationship's `:START_ID` and
`:END_ID`, and typed columns (`year:int`, `traits:string[]` with list items joined by `;`). To load them into
[Relate](https://relatedb.ai):

```
relate import --database westphall.rl \
  --nodes nodes/work.csv --nodes nodes/episode.csv --nodes nodes/figment.csv --nodes nodes/occurrence.csv \
  --nodes nodes/claim.csv --nodes nodes/source.csv --nodes nodes/step.csv --nodes nodes/release.csv \
  --nodes nodes/question.csv \
  --relationships PRESENTS=edges/presents.csv --relationships ORIGINATES=edges/originates.csv \
  --relationships CONTAINS=edges/contains.csv --relationships HAS_PART=edges/has_part.csv \
  --relationships ASSERTS=edges/asserts.csv --relationships FROM=edges/from.csv \
  --relationships MADE_BY=edges/made_by.csv --relationships RECORDED_IN=edges/recorded_in.csv \
  --relationships RAISED_ON=edges/raised_on.csv
```

or take the ready-made graph from Downloads. Whatever you build from it, credit the sources and share it under the
same licence: see Licence below.

## Downloads

The same data as databases, attached to the [GitHub release](https://github.com/jordyarms/tommy-westphall-universe/releases/tag/westphall-f52229c) of each tag rather than kept
in git:

- [`westphall-f52229c.rl.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-f52229c/westphall-f52229c.rl.gz) (2.0 MB), sha256 `41e913de3991ac7dd99ed3a2d0345d2316a164496c0b027173f70765f0f38a64`
- [`westphall-f52229c.sqlite.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-f52229c/westphall-f52229c.sqlite.gz) (4.0 MB), sha256 `4671e839fa6bf62336d0c56939c2887e747a42f2e82da0bc199e18b4124cde6b`

The Relate file is the graph, ready for openCypher queries: `gunzip` it and run `relate query "MATCH (w:Work)
RETURN count(w)" -d westphall-f52229c.rl`. The SQLite file has one table per CSV file, with the same columns.

## Files

| File | Rows |
|---|---|
| `edges/asserts.csv` | 23,105 |
| `edges/contains.csv` | 11,599 |
| `edges/from.csv` | 11,754 |
| `edges/has_part.csv` | 1,997 |
| `edges/made_by.csv` | 23,112 |
| `edges/originates.csv` | 3,346 |
| `edges/presents.csv` | 11,519 |
| `edges/raised_on.csv` | 1,246 |
| `edges/recorded_in.csv` | 28 |
| `nodes/claim.csv` | 11,754 |
| `nodes/episode.csv` | 1,997 |
| `nodes/figment.csv` | 3,925 |
| `nodes/occurrence.csv` | 11,519 |
| `nodes/question.csv` | 1,052 |
| `nodes/release.csv` | 1 |
| `nodes/source.csv` | 7 |
| `nodes/step.csv` | 28 |
| `nodes/work.csv` | 4,758 |
| `model.arrows.json` | |
| `report.json` | |
| `prov.jsonld` | |

## Filtering

The data records what the sources say; nothing in it is weighted or ranked. Labels are the filters: leave out films
with `NOT w:Film`, brands with `NOT f:Brand`, footage with `NOT o:Footage`, anything real with `NOT x:Nonfiction`.
The wiki community's own structure is carried as it stands:

- `connection_type` (claims): the wiki's
  [types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections), read from
  the heading each claim sits under: parent, spin-off, franchise, contiguous, brand, other, noncontiguous,
  unsubstantiated, disputed. Gow and Crowe's claims have none: they do not categorize connections.
- `kind` (claims): disputed, or a claim from a "non-Westphall" section.
- `only_connection` (works): the wiki files a work under Noncontiguous, Disputed or Unsubstantiated connections when
  that is its only connection to Westphall.
- `traits` (works): animated, part animated, anthology, reality, sketch comedy, from Wikidata; empty means not
  known, not "none".
- `intent` (occurrences): whether the makers meant the connection, where a source says.

The [rules](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe), as filters,
if you want them:

| Rule | Filter |
|---|---|
| television series, miniseries and television films count; theatrical and direct-to-video films are kept on the wiki but not in Westphall | work labels (`:Series`, `:Miniseries`, `:TVFilm`, `:Film`, `:DirectToVideo`) |
| spin-offs count if they aired on their own; a backdoor pilot alone does not | `:Carried` occurrences' `derivation` and `backdoor_pilot` |
| anthology, reality, sketch comedy and animated productions are not in Westphall | work `traits` |
| fictional characters count; Santa Claus and the like only when the same actor plays them | figment `role_kind` (legendary), the claim's `mode` (same_actor) on `ASSERTS` |
| real people as themselves do not count | `:Person`, `:Nonfiction` |
| fictional places specific to a work count; real places do not | `:Place` without `:Nonfiction` |
| fictional products that matter to a work count; real products do not | `:Brand` without `:Nonfiction` |
| stock footage counts only if it implies a shared continuity | `:Footage`: recorded, never weighted |

Some nodes have no kind label yet: 206 works with no known form, 5 figments, 119 occurrences whose claims do not say how. They are counted in `report.json`, and the figments among them
carry a question.

## How it was made, and how good it is

Claims were taken from the sources by script and by a self-hosted model (qwen3:30b-a3b), and the doubtful ones read
by Claude (claude-opus-5-5); each claim's `MADE_BY` steps say which. The figments the extraction left without a kind
were read by Claude, one by one, from their claims' text (Gow and Crowe's from a local copy, which is not
published): each was given its kind, or read as no figment at all ("crossed over", "follows", an episode title),
in which case a question asks what connects the works its claim names. The same reading gave homes to figments the
extraction left without one where a quote names where they come from ("Cyberdyne from *The Terminator*"), merged
figments written twice under one home ("Tyrell Corporation", "The Tyrell corporation"), and corrected names and
labels where the extraction took an actor or a maker for the figment. These readings are steps of their own (`nodes/step.csv`,
`prov.jsonld`). Works are matched to
Wikidata by title, type and year (`wikidata_status`: `auto` is a machine match no person has confirmed yet; an
automatic match to a television episode, a company, a list, a literary work or a meteor shower was dropped, with the year and traits
it gave, and became a question).

Accuracy was measured on a simple random sample of 100 occurrences, each read against its sources by Claude
(claude-opus-5-5), on the build just before this release (westphall-d9b5201). Each was asked two questions. Does the
figment occur in that work or episode, as the source says? 99 of 100 (95% interval 95% to 100%). Are its labels, name,
home and role right? 85 of 100 (77% to 91%): the errors were mostly in how a figment occurs (a place that is the
setting labelled a prop) or what kind it is (a newspaper headline read as an object, a crew as a brand). A home the
data leaves blank was not counted as an error. Eleven of the fifteen errors were corrected for this release; four
remain (two characters held as one figment, an episode of a series shown on a TV, an episode title taken from the
source's sentence, a label the source does not support). This release also moves seven connections from the character
who speaks of another work to the figment they speak of (Paul Lochner, the lead of *Medical Center*, mentioned in
*St. Elsewhere*, among them); nothing else changed. Of 32 works matched to Wikidata automatically and read,
31 were the right item, and the wrong one was dropped. These figures are not comparable to the first draft's, which
measured links between works.

Wikidata's "follows" and "followed by" were taken as lineage. For some series of films they record the order of
release rather than one film carrying on from another, as in the Marvel Cinematic Universe: 57 `:Carried`
occurrences rest on them alone (their claims' `basis` on `ASSERTS` says so).

Nothing here is confirmed by a person yet. Corrections are welcome.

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

Each claim links to the wiki page at the revision it was read from, whose history lists its authors, or to the Gow
and Crowe page it came from. Episode details that Wikidata lacks come from TVmaze; an episode's `source` says which.
IMDb ids are links back to IMDb, matched with IMDb's non-commercial datasets; no other IMDb data is included.

## Provenance

`prov.jsonld` is a W3C PROV-O document (JSON-LD) of how this release came to be: the sources as captured, every step
that made data, and who or what did it. A step records the commit its output was recorded in, the sha256 of its
code and outputs, and for a model step the model's digest, the prompt's sha256, the model options and the sha256 of
its results. The same steps are nodes in the graph, so each claim can be followed to the steps that made it.

`croissant.json` describes the files for dataset catalogues and tools (Croissant 1.0). `VERSION.json` gives the
commit and every file's sha256.

## April 2, and 2028

Tommy Westphall, the boy whose snow globe holds this whole universe, is autistic. This data is meant, in the end,
to help promote World Autism Awareness Day, held every year on April 2, and above all in 2028: forty years since the
last episode of *St. Elsewhere* aired.

- [World Autism Awareness Day](https://www.un.org/en/observances/autism-day) at the United Nations
- [World Autism Awareness Day](https://en.wikipedia.org/wiki/World_Autism_Awareness_Day) on Wikipedia

Links to charities will follow.
