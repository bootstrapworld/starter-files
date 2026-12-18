use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/ai", "../libraries/core.arr")
import csv as csv

# Creature Cards Starter File
#
# This file defines three tables:
#
#   creatures - the numbers:  ID, element, attack, defense, speed, hp, win-rate
#   texts     - the words:    ID, ELEMENT, DOC   (DOC is the card's flavor text)
#   testing   - 12 brand-new creatures, with the same columns as creatures.
#               Don't use them to build a model: save them for checking it!
#
# In every table, the ID is the creature's name (e.g. "Cindling").

# Handy list of the four numeric stats, for similarity and regression
stats = [list: "attack", "defense", "speed", "hp"]

# The data lives in the curriculum repository, as CSV files
DATA-URL = "https://raw.githubusercontent.com/bootstrapworld/curriculum/main/lessons/Projects/project-ai-creature-cards/langs/en-us/resources/"

# load-csv :: String -> Table
# consumes the name of one of the project's CSV files, and produces a table
fun load-csv(file):
  load-table: id, name, element, attack, defense, speed, hp, win-rate, flavor-text
    source: csv.csv-table-url(DATA-URL + file, {
        header-row: true,
        infer-content: true
      })
  end
end

raw-creatures = load-csv("creatures.csv")
raw-testing = load-csv("creatures-testing.csv")

# The numbers: the creature's name becomes its ID
creatures = raw-creatures
  .select-columns([list: "name", "element", "attack", "defense", "speed", "hp", "win-rate"])
  .rename-column("name", "ID")

testing = raw-testing
  .select-columns([list: "name", "element", "attack", "defense", "speed", "hp", "win-rate"])
  .rename-column("name", "ID")

# The words: ID, ELEMENT, and DOC (the creature's flavor-text)
texts = raw-creatures
  .select-columns([list: "name", "element", "flavor-text"])
  .rename-column("name", "ID")
  .rename-column("element", "ELEMENT")
  .rename-column("flavor-text", "DOC")

# element-img :: Row -> Image
# given a row from the creatures table, produce an emoji for its element
fun element-img(r):
  if      (r["element"] == "fire"):     text("🔥", 20, "black")
  else if (r["element"] == "water"):    text("💧", 20, "black")
  else if (r["element"] == "electric"): text("⚡", 20, "black")
  else if (r["element"] == "rock"):     text("🪨", 20, "black")
  else if (r["element"] == "grass"):    text("🌿", 20, "black")
  end
end

#####################################################################
# PART 0: Meet the Data

# Take a look at the tables, and then make some charts!
# bar-chart(creatures, "element")
# image-dot-plot(creatures, "speed", element-img)

# Define blazey to be the row with the ID "Blazey"
blazey = creatures.filter({(r): r["ID"] == "Blazey"}).row-n(0)

#####################################################################
# PART 1: Decision Trees

# my-classifier :: Row -> String
# consumes a creature, and predicts its element
# fill in the `...` with your splits and leaf nodes!
fun my-classifier(r):
  if r[...] > ...:
    ...
  else:
    ...
  end
end

# You can test out any classifier function using `classify` and `confusion-matrix`
# classify(creatures, "element", my-classifier)
# confusion-matrix(creatures, "element", my-classifier)

# How does your classifier do on creatures it has never seen?
# classify(testing, "element", my-classifier)

# Or let the computer build the tree for you!
tree-2 = build-tree(creatures, stats, "element", 2)
tree-3 = build-tree(creatures, stats, "element", 3)
tree-4 = build-tree(creatures, stats, "element", 4)

#####################################################################
# PART 2: Measuring Similarity

# distance-similarity :: Table, String, List<String> -> Table
# angle-similarity :: Table, String, List<String> -> Table
# Both consume the creatures table, the ID of a creature, and the
# columns to use. They produce a table sorted by similarity to that creature.

# distance-similarity(creatures, "Cindling", stats)
# angle-similarity(creatures, "Cindling", stats)

#####################################################################
# PART 3: Centroids

# Write a function that consumes a creature and returns the element of the
# closest centroid. Start by computing the centroids!
# Hint: you can filter the creatures table to just one element, and then
# compute the mean of each column with mean(table, "column").
# fire-creatures = creatures.filter({(r): r["element"] == "fire"})
# mean(fire-creatures, "attack")

#####################################################################
# PART 4: Simple Regression

# lr-plot :: Table, String, String, String -> Image
# consumes a table, the column to use for labels, the explanatory
# variable and the response variable
# lr-plot(creatures, "ID", "attack", "win-rate")

# fun attack-predictor(r): (... * r["attack"]) + ... end

#####################################################################
# PART 5: Multiple Regression

# regression-model-fun :: Table, List<String>, String -> (Row -> Number)
# regression-model-code :: Table, List<String>, String -> String
# attack-speed-fit = regression-model-fun(creatures, [list: "attack", "speed"], "win-rate")
# regression-model-code(creatures, [list: "attack", "speed"], "win-rate")

# How well does it predict the win-rates of creatures it has never seen?
# build-column(testing, "predicted", attack-speed-fit)

#####################################################################
# PART 6: Natural Language

# The words from each card, with the stop words and punctuation removed
norm-texts = normalize-text-table(texts, "DOC")

# bags-of-words :: A table with one column per word. ELEMENT and ID are ignored.
bags = add-bag-cols(norm-texts, "DOC")

# Find the creatures whose flavor text is the most similar to Blazey's
# all-cols-similarity(bags, "Blazey")

#####################################################################
# PART 7: Language Models

# corpus-of :: String -> String
# consumes an element, and produces all of the flavor text from that element's
# creatures, in lowercase. Keep the punctuation: the model learns where
# sentences end from the periods!
fun corpus-of(element):
  docs = texts.filter({(r): r["ELEMENT"] == element}).column("DOC")
  lowercase(docs.join-str(" "))
end

fire-model = stat-lang-model(corpus-of("fire"))
all-model  = stat-lang-model(
  lowercase(texts.column("DOC").join-str(" ")))

# completions(fire-model, "it")
# generate-sentence(fire-model, 50)
# generate-text(fire-model, 50)
