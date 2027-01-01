// Conformance to model 4 beyond what db.ontology.apply() enforces: each query counts what breaks one rule.
// Run: relate query --database westphall.rl < conformance.cypher   (every count should be 0)
MATCH (n) WHERE none(l IN labels(n) WHERE l IN ["Work", "Episode", "Figment", "Occurrence", "Claim", "Source", "Step", "Release", "Question"]) WITH count(n) AS violations RETURN 'a node of no kind in the model' AS rule, violations;
MATCH (n:Work) WHERE any(l IN labels(n) WHERE NOT l IN ["Work", "Film", "TVFilm", "ShortFilm", "DirectToVideo", "Series", "Miniseries", "WebSeries", "TVSpecial", "UnsoldPilot", "Literature", "Comic", "Collection"]) WITH count(n) AS violations RETURN 'a Work label outside the model' AS rule, violations;
MATCH (n:Episode) WHERE any(l IN labels(n) WHERE NOT l IN ["Episode"]) WITH count(n) AS violations RETURN 'an Episode label outside the model' AS rule, violations;
MATCH (n:Figment) WHERE any(l IN labels(n) WHERE NOT l IN ["Figment", "Character", "Person", "Place", "Organization", "Brand", "Object", "ConceptDesign", "Event", "Concept", "Universe", "Nonfiction"]) WITH count(n) AS violations RETURN 'a Figment label outside the model' AS rule, violations;
MATCH (n:Occurrence) WHERE any(l IN labels(n) WHERE NOT l IN ["Occurrence", "Appearance", "Mention", "Prop", "Footage", "Performance", "Adaptation", "Carried"]) WITH count(n) AS violations RETURN 'an Occurrence label outside the model' AS rule, violations;
MATCH (n:Claim) WHERE any(l IN labels(n) WHERE NOT l IN ["Claim", "Review"]) WITH count(n) AS violations RETURN 'a Claim label outside the model' AS rule, violations;
MATCH (n:Source) WHERE any(l IN labels(n) WHERE NOT l IN ["Source"]) WITH count(n) AS violations RETURN 'a Source label outside the model' AS rule, violations;
MATCH (n:Step) WHERE any(l IN labels(n) WHERE NOT l IN ["Step"]) WITH count(n) AS violations RETURN 'a Step label outside the model' AS rule, violations;
MATCH (n:Release) WHERE any(l IN labels(n) WHERE NOT l IN ["Release"]) WITH count(n) AS violations RETURN 'a Release label outside the model' AS rule, violations;
MATCH (n:Question) WHERE any(l IN labels(n) WHERE NOT l IN ["Question"]) WITH count(n) AS violations RETURN 'a Question label outside the model' AS rule, violations;
MATCH (a)-[r:CONTAINS]->(b) WHERE NOT ((a:Episode AND b:Occurrence) OR (a:Work AND b:Occurrence)) WITH count(r) AS violations RETURN 'CONTAINS between kinds the model does not join' AS rule, violations;
MATCH (a)-[r:RAISED_ON]->(b) WHERE NOT ((a:Question AND b:Figment) OR (a:Question AND b:Occurrence) OR (a:Question AND b:Work)) WITH count(r) AS violations RETURN 'RAISED_ON between kinds the model does not join' AS rule, violations;
MATCH (o:Occurrence) WHERE COUNT { (o)-[:PRESENTS]->() } <> 1 WITH count(o) AS violations RETURN 'an occurrence presenting other than one figment' AS rule, violations;
MATCH (o:Occurrence) WHERE NOT EXISTS { (:Work|Episode)-[:CONTAINS]->(o) } WITH count(o) AS violations RETURN 'an occurrence no work or episode contains' AS rule, violations;
MATCH (o:Occurrence) WHERE NOT EXISTS { (:Claim)-[:ASSERTS]->(o) } WITH count(o) AS violations RETURN 'an occurrence no claim asserts' AS rule, violations;
MATCH (e:Episode) WHERE COUNT { (:Work)-[:HAS_PART]->(e) } <> 1 WITH count(e) AS violations RETURN 'an episode not part of exactly one work' AS rule, violations;
MATCH (c:Claim) WHERE NOT EXISTS { (c)-[:FROM]->(:Source) } WITH count(c) AS violations RETURN 'a claim from no source' AS rule, violations;
