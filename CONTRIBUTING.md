# Commenting and contributing

This data is out for comment (see Request for comments in the README). Comments come in as GitHub issues, one of
four forms: a correction, a missing connection, the schema, ontology or properties, or how well it serves your
purposes. Please keep to one link or one
question per issue, and give ids from the CSV files where you can (`links.csv` names each link's `facts`, which are
the ids in `appearances.csv` and `lineage.csv`).

Each accepted correction becomes a row of the project's review log: what was reviewed (its id), the verdict
(confirm, reject or correct), the field and new value for a correction, the evidence you gave, your GitHub handle
and the date. The next release applies it and says so in `reviews.csv`. Ids stay the same from release to release,
so a correction keeps its place.

Pull requests that edit the CSV files cannot be merged as they are, since every file is rebuilt from the sources at
each release; open an issue instead, and the change will be made where the data comes from.

By commenting you agree that your correction, and your GitHub handle as its reviewer, may be published in the data
under CC BY-SA 4.0.
