# Tommy Westphall universe: crossover graph (westphall-b6c1266)

**Status: request for comments.** A second public draft, on a new model, open to challenge. Does it serve your purposes? See [Request for comments](#request-for-comments).

## About

*St. Elsewhere* ended in 1988 with a boy, Tommy Westphall, gazing into a snow globe that holds the hospital: the whole series, it seems, was his imagining. Its characters had crossed over into other shows, and those shows into others again, so all of them are in the snow globe too. This is that web as data: the films and television shows, the characters, places, brands and other things that turn up in more than one of them, every time one turns up somewhere, and the claims that say so. Every claim points back to where it can be checked.

The data does not say where the universe ends. Which works belong, and which kinds of connection count, is for whoever uses it to decide: everything carries the labels and properties to decide with, so you can draw your own graph.

Free to use, share and build on under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

Want to celebrate or partner with us? See [below](#celebrating-and-supporting-the-autistic-community).

## Recognition of sources

This data rests above all on the community of the [Tommy Westphall Universe wiki](https://tommywestphall.fandom.com) on Fandom. Its editors have traced these connections one by one, episode by episode, and worked out together how to tell them apart: a crossover from a passing reference, a link that keeps two continuities from one that does not, a connection shown on screen from one that is only hoped for. Nearly every claim here comes from their pages, and each links back to the revision it was read from, whose history names its authors. We will keep doing our best to follow the community's own structure: its [Manual of Style](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style) and its [types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections).

Keith Gow and Ash Crowe charted this universe long before this graph. Their master list and crossover grid at [thetommywestphall.wordpress.com](https://thetommywestphall.wordpress.com/the-master-list/) showed that the Westphall universe could be worked out show by show and drawn as one connected map, and the wiki's [rules for the Tommy Westphall Universe](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe) are theirs. Their 2016 crossover key is among this graph's sources, credited claim by claim. Their own words are not copied here, so read the lists themselves at their site.

Thanks also to Wikidata and TVmaze, whose open data puts each work and episode in its place, and names who crossed over in many crossover episodes.

## The data model

The data is a graph, and its model comes in two files:

- [`model.arrows.json`](model.arrows.json) is the model as a diagram. It shows every node type with its labels, every relationship, and every property with its type and meaning.
- [`ontology.json`](ontology.json) is the same model in machine-readable form, an [Ontology Graph Spec](https://neo4j.com/docs/ontology-graph-spec/) document. You can check a graph against it (see [Using this repository](#using-this-repository)).

The shape at its centre is a stepping stone. A **figment** (a character, place, brand, object, concept, event or a whole universe) is what can turn up in more than one work. Each time it turns up is an **occurrence**, contained in the work, or in the episode where it happens, and presenting the figment. Two works are connected when the same figment occurs in both, or occurs in one and comes from the other:

```text
(:Work)-[:HAS_PART]->(:Episode)-[:CONTAINS]->(:Occurrence)-[:PRESENTS]->(:Figment)<-[:ORIGINATES]-(:Work)
```

The whole model, drawn from `model.arrows.json` (the labels under each name are the kinds it can be):

```mermaid
---
config:
  flowchart:
    wrappingWidth: 400
---
flowchart TB
    Work["<b>Work</b><br/><small>Film · TVFilm · ShortFilm</small><br/><small>DirectToVideo · Series · Miniseries</small><br/><small>WebSeries · TVSpecial · UnsoldPilot</small><br/><small>Literature · Comic · Collection</small>"]
    Episode["<b>Episode</b>"]
    Figment["<b>Figment</b><br/><small>Character · Person · Place</small><br/><small>Organization · Brand · Object</small><br/><small>ConceptDesign · Event · Concept</small><br/><small>Universe · Nonfiction</small>"]
    Occurrence["<b>Occurrence</b><br/><small>Appearance · Mention · Prop</small><br/><small>Footage · Performance · Adaptation</small><br/><small>Carried</small>"]
    Claim["<b>Claim</b><br/><small>Review</small>"]
    Source["<b>Source</b>"]
    Step["<b>Step</b>"]
    Release["<b>Release</b>"]
    Question["<b>Question</b>"]
    Work -- HAS_PART --> Episode
    Work -- ORIGINATES --> Figment
    Work -- CONTAINS --> Occurrence
    Episode -- CONTAINS --> Occurrence
    Figment -- MEMBER_OF --> Figment
    Occurrence -- PRESENTS --> Figment
    Claim -- ASSERTS --> Occurrence
    Claim -- CONTESTS --> Claim
    Claim -- FROM --> Source
    Claim -- MADE_BY --> Step
    Claim -- ANSWERS · RAISES --> Question
    Step -- RECORDED_IN --> Release
    Question -- RAISED_ON --> Work
    Question -- RAISED_ON --> Figment
    Question -- RAISED_ON --> Occurrence
    classDef k0 fill:#2B6CB0,stroke:#2B6CB0,color:#ffffff
    class Work,Episode k0
    classDef k1 fill:#2F855A,stroke:#2F855A,color:#ffffff
    class Figment k1
    classDef k2 fill:#68A57E,stroke:#68A57E,color:#ffffff
    class Occurrence k2
    classDef k3 fill:#975A16,stroke:#975A16,color:#ffffff
    class Claim,Source,Step,Release k3
    classDef k4 fill:#4A5568,stroke:#4A5568,color:#ffffff
    class Question k4
```

### Seeing the model in arrows.app

[arrows.app](https://arrows.app) is a free tool from Neo4j Labs for drawing graphs. It runs in the browser, with no account needed.

1. Download [`model.arrows.json`](model.arrows.json). On GitHub, open the file and choose *Download raw file*.
2. Open [arrows.app](https://arrows.app).
3. From the *File* menu, choose *Import*, then choose the file or paste its contents.

To propose a change to the model, make it in arrows.app, export it as JSON, and attach the file to an issue (see [Request for comments](#request-for-comments)).

### The node types

| Node | Labels to filter by | Relationships from it | Properties |
|---|---|---|---|
| **Work** | Film, TVFilm, ShortFilm, DirectToVideo, Series, Miniseries, WebSeries, TVSpecial, UnsoldPilot, Literature, Comic, Collection | `CONTAINS` → Occurrence; `HAS_PART` → Episode; `ORIGINATES` → Figment | `title`, `year`, `form_from`, `traits`, `on_wiki`, `wiki_url`, `only_connection`, `wikidata_status`, `urns` |
| **Episode** | — | `CONTAINS` → Occurrence | `title`, `season`, `number`, `aired`, `source`, `urns` |
| **Figment** | Character, Person, Place, Organization, Brand, Object, ConceptDesign, Event, Concept, Universe, Nonfiction | `MEMBER_OF` → Figment | `name`, `scope`, `role_kind`, `wiki_url`, `urns` |
| **Occurrence** | Appearance, Mention, Prop, Footage, Performance, Adaptation, Carried | `PRESENTS` → Figment | `role`, `derivation`, `backdoor_pilot`, `intent`, `intent_basis` |
| **Claim** | Review | `ANSWERS` → Question; `ASSERTS` → Occurrence; `CONTESTS` → Claim; `FROM` → Source; `MADE_BY` → Step; `RAISES` → Question | `url`, `section`, `quote`, `quote_context`, `kind`, `connection_type`, `reviewer`, `evidence_sha256` |
| **Source** | — | — | `title`, `author`, `licence`, `licence_url`, `url`, `captured`, `used_for` |
| **Step** | — | `RECORDED_IN` → Release | `method`, `detail`, `description`, `rows_made`, `commit`, `started`, `ended`, `prompt_sha256`, `results_sha256` |
| **Release** | — | — | `name`, `commit`, `licence`, `licence_url`, `attribution`, `changes` |
| **Question** | — | `RAISED_ON` → Figment; `RAISED_ON` → Occurrence; `RAISED_ON` → Work | `asks`, `topic`, `options`, `option_labels`, `option_notes`, `raised` |

Labels after the first are filters: a figment is a `:Figment:Character`, a `:Figment:Universe`, and so on, and a query can ask for one kind or leave it out. Every node also has a `urn`, its stable identifier.

A **Universe** figment is shared by a work and the sequels, prequels and spin-offs the sources say came from it. How homes, labels, universes and claims are decided is in [METHOD.md](METHOD.md).

### Asking it questions

Load the graph (see Downloads) and ask in openCypher. Which works does Norm Peterson connect, and which is his home?

```cypher
MATCH (f:Figment {name:'Norm Peterson'})
OPTIONAL MATCH (h:Work)-[:ORIGINATES]->(f)
MATCH (f)<-[:PRESENTS]-(:Occurrence)<-[:CONTAINS]-(c)
OPTIONAL MATCH (w:Work)-[:HAS_PART]->(c)
RETURN collect(DISTINCT h.title) AS home, collect(DISTINCT coalesce(w.title, c.title)) AS works
```

A shortest chain from *Breaking Bad* to *St. Elsewhere*, leaving out brands and footage:

```cypher
MATCH p = SHORTEST 1 (:Work {title:'Breaking Bad'})
  ((x)-[:HAS_PART|CONTAINS|PRESENTS|ORIGINATES]-(y:!Brand&!Footage))+
  (:Work {title:'St. Elsewhere'})
RETURN [n IN nodes(p) WHERE n:Work OR n:Figment | coalesce(n.title, n.name)] AS steps
```

`ALL SHORTEST` returns every chain of that length.

## Request for comments

This is a draft, open for comment on the data model and its properties. Corrections and gaps are welcome too.

As of 31 December 2026, a random sample of 200 occurrences, read against their sources on build westphall-fbd5b11, found 193 occurring where the data says and 170 described correctly in every detail (name, kind, home and role). Nearly all the errors found were corrected before this release.

Please use the forms under [Issues](https://github.com/jordyarms/tommy-westphall-universe/issues/new/choose): a correction, a missing connection, an answer to one of the data's open questions, or a comment on the model.

## Using this repository

This repository holds the data only, one commit and tag per release; the tag is the release name, and `VERSION.json` gives the build's commit and every file's sha256. To use it in another project, add it as a git submodule and pin a release:

```sh
git submodule add https://github.com/jordyarms/tommy-westphall-universe.git data/westphall
git -C data/westphall checkout westphall-b6c1266
```

`nodes/` holds one UTF-8 CSV per kind of node and `edges/` one per kind of relationship, in the bulk-import form graph databases share: a node's `urn:ID` and stacked `:LABEL`s (joined with `;`), a relationship's `:START_ID` and `:END_ID`, and typed columns (`title:string`, `year:int`, `traits:string[]` with list items joined by `;`). To load them into [Relate](https://relatedb.ai):

```sh
relate import --database westphall.rl \
  --nodes nodes/work.csv --nodes nodes/episode.csv --nodes nodes/figment.csv --nodes nodes/occurrence.csv \
  --nodes nodes/claim.csv --nodes nodes/source.csv --nodes nodes/step.csv --nodes nodes/release.csv \
  --nodes nodes/question.csv \
  --relationships PRESENTS=edges/presents.csv --relationships ORIGINATES=edges/originates.csv \
  --relationships CONTAINS=edges/contains.csv --relationships HAS_PART=edges/has_part.csv \
  --relationships ASSERTS=edges/asserts.csv --relationships FROM=edges/from.csv \
  --relationships MADE_BY=edges/made_by.csv --relationships RECORDED_IN=edges/recorded_in.csv \
  --relationships RAISED_ON=edges/raised_on.csv --relationships RAISES=edges/raises.csv \
  --relationships MEMBER_OF=edges/member_of.csv
```

or take the ready-made graph from Downloads. Whatever you build from it, credit the sources and share it under the same licence: see Licence below.

To check a graph against the model in `ontology.json`, before or after you change it: in Relate (the ontology procedures are a preview feature), setting and applying it turns it into constraints: every node's `urn` a key, every property its type, every relationship type that joins one kind to one kind held to them. A change that breaks one is refused.

```sh
export RELATE_PREVIEW=ontology
relate query 'CALL db.ontology.set($o)' --param "o=$(jq -Rs . ontology.json)" --database westphall.rl
relate query 'CALL db.ontology.apply()' --database westphall.rl
```

What that cannot say, `conformance.cypher` counts: labels outside the model, `CONTAINS` and `RAISED_ON` between kinds the model does not join, and an occurrence that presents other than one figment, sits in no work or episode, or no claim asserts. Every count is 0 in this release:

```sh
relate query --database westphall.rl < conformance.cypher
```

## Downloads

Attached to each [GitHub release](https://github.com/jordyarms/tommy-westphall-universe/releases/tag/westphall-b6c1266):

- [`westphall-b6c1266.rl.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-b6c1266/westphall-b6c1266.rl.gz) (2.0 MB), sha256 `6e19f371440aab892778fcc0f735e9c217bf0bd882b9dd82abd62d32b2dd4607`
- [`westphall-b6c1266.sqlite.gz`](https://github.com/jordyarms/tommy-westphall-universe/releases/download/westphall-b6c1266/westphall-b6c1266.sqlite.gz) (3.9 MB), sha256 `4c440901146e7e896533986e5d827d367f79ea1bab03ac47a986be27eb9190d9`

The Relate file is the graph, ready for openCypher queries: `gunzip` it and run `relate query "MATCH (w:Work) RETURN count(w)" -d westphall-b6c1266.rl`. The SQLite file has one table per CSV file, with the same columns.

## Filtering

The data records what the sources say; nothing in it is weighted or ranked. Labels are the filters: leave out films with `NOT w:Film`, brands with `NOT f:Brand`, footage with `NOT o:Footage`, anything real with `NOT x:Nonfiction`. The wiki community's own structure is carried as it stands:

- `connection_type` (claims): the wiki's [types of connections](https://tommywestphall.fandom.com/wiki/Westphall:Manual_of_Style/Connections), read from the heading each claim sits under: parent, spin-off, franchise, contiguous, brand, other, noncontiguous, unsubstantiated, disputed. Gow and Crowe's claims have none: they do not categorize connections.
- `kind` (claims): disputed, or a claim from a "non-Westphall" section.
- `only_connection` (works): the wiki files a work under Noncontiguous, Disputed or Unsubstantiated connections when that is its only connection to Westphall.
- `traits` (works): animated, part animated, anthology, reality, sketch comedy, from Wikidata; empty means not known, not "none".
- `intent` (occurrences): whether the makers meant the connection, where a source says.

The [rules](https://tommywestphall.fandom.com/wiki/Westphall:Rules_for_the_Tommy_Westphall_Universe), as filters, if you want them:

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

Some nodes have no kind label yet: 83 works with no known form, 14 occurrences whose claims do not say how. They are counted in `report.json`, and the figments among them carry a question.

## How it was made

This data relies heavily on large language models: they made it possible to compile, structure and clean it at this scale. Claims were extracted from the sources, in part by a self-hosted model, the doubtful ones were read by Claude, and Claude helped define the model and check the data against it. Each claim's `MADE_BY` steps say which. [METHOD.md](METHOD.md) describes how the data is made.

## Licence

Use it, share it, change it and build on it, for any purpose, commercial or not. Two conditions come with it, both from [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): credit the sources (the list below, or NOTICE, does it), and share what you make from it under the same licence.

`LICENSE` is the licence in full; `NOTICE` is the attribution and the changes made, ready to copy.

## Sources

- **Tommy Westphall Universe wiki (Fandom)** (Fandom contributors), https://tommywestphall.fandom.com: [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). Used for claims read from page text; page titles.
- **Gow and Crowe crossover grid key, 2016** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for claims read from the 2016 crossover grid key.
- **Gow and Crowe show list, 2015** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for which shows the 2015 list names.
- **Gow and Crowe show list, 2016** (Keith Gow and Ash Crowe), https://thetommywestphall.wordpress.com/the-master-list/: All rights reserved. Used for which shows the 2016 list names.
- **IMDb** (IMDb.com, Inc.), https://www.imdb.com: [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/). Used for work and episode ids only, for links back to IMDb (matched by title, year, season and number; no IMDb data is included).
- **TVmaze** (TVmaze contributors), https://www.tvmaze.com: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Used for episode titles, seasons, numbers and ids where Wikidata names no fitting episode.
- **Wikidata** (Wikidata contributors), https://www.wikidata.org: [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Used for item ids, labels, types, years and external ids of works.

Each claim links to the wiki page at the revision it was read from, whose history lists its authors, or to the Gow and Crowe page it came from. Episode details that Wikidata lacks come from TVmaze; an episode's `source` says which. IMDb ids are links back to IMDb, matched with IMDb's non-commercial datasets; no other IMDb data is included.

## Provenance

`prov.jsonld` (W3C PROV-O) records how this release came to be, step by step: the sources as captured, every step that made data, and who or what did it.

`croissant.json` describes the files for dataset catalogues and tools (Croissant 1.0). `VERSION.json` lists every file, its rows and its sha256.

## Celebrating and supporting the autistic community

Tommy Westphall, the boy whose snow globe holds this whole universe, is autistic. This graph celebrates his imagination, and the imagination of everyone who has traced his universe since.

You can celebrate with us:

- **18 June:** [Autistic Pride Day](https://en.wikipedia.org/wiki/Autistic_Pride_Day)
- **2 April:** [World Autism Day](https://www.un.org/en/observances/autism-day) ([Wikipedia](https://en.wikipedia.org/wiki/World_Autism_Awareness_Day))
- **25 May 2028:** forty years since the final episode of *St. Elsewhere*, "The Last One", first aired, on 25 May 1988

If you'd like to partner with us on any of these, please [open an issue](https://github.com/jordyarms/tommy-westphall-universe/issues/new) and tell us what you have in mind.
