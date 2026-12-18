use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/ai", "../libraries/core.arr")
import csv as csv

# Animal Shelter Starter File
#
# This file defines three tables:
#
#   animals - the numbers:  ID, species, weight, age, energy, friendliness, days-to-adoption
#   bios - the words:    ID, SPECIES, DOC   (DOC is each animal's adoption bio)
#   testing - 12 brand-new animals, with the same columns as animals.
#             Don't use them to build a model: save them for checking it!
#
# In every table, the ID is the animal's name (e.g. "Tango").

# Handy list of the four numeric columns, for similarity and regression
stats = [list: "weight", "age", "energy", "friendliness"]

# The data lives in the curriculum repository, as CSV files
DATA-URL = "https://raw.githubusercontent.com/bootstrapworld/curriculum/main/lessons/Projects/project-ai-animal-shelter/langs/en-us/resources/"

# load-csv :: String -> Table
# consumes the name of one of the project's CSV files, and produces a table
fun load-csv(file):
  load-table: id, name, species, weight, age, energy, friendliness, days-to-adoption, bio
    source: csv.csv-table-url(DATA-URL + file, {
        header-row: true,
        infer-content: true
      })
  end
end

raw-animals = load-csv("animals.csv")
raw-testing = load-csv("animals-testing.csv")

# The numbers: the animal's name becomes its ID
animals = raw-animals
  .select-columns([list: "name", "species", "weight", "age", "energy", "friendliness", "days-to-adoption"])
  .rename-column("name", "ID")

testing = raw-testing
  .select-columns([list: "name", "species", "weight", "age", "energy", "friendliness", "days-to-adoption"])
  .rename-column("name", "ID")

# The words: ID, SPECIES, and DOC (the animal's bio)
bios = raw-animals
  .select-columns([list: "name", "species", "bio"])
  .rename-column("name", "ID")
  .rename-column("species", "SPECIES")
  .rename-column("bio", "DOC")

# species-img :: Row -> Image
# given a row from the animals table, produce an emoji for its species
fun species-img(r):
  if      (r["species"] == "dog"): text("🐶", 20, "black")
  else if (r["species"] == "cat"): text("🐱", 20, "black")
  else if (r["species"] == "rabbit"): text("🐰", 20, "black")
  else if (r["species"] == "lizard"): text("🦎", 20, "black")
  else if (r["species"] == "bird"): text("🐦", 20, "black")
  end
end

#####################################################################
# PART 0: Meet the Data

# Take a look at the tables, and then make some charts!
# bar-chart(animals, "species")
# image-dot-plot(animals, "friendliness", species-img)

# Define a row from the table
a-row = animals.filter({(r): r["ID"] == "Tango"}).row-n(0)

#####################################################################
# PART 1: Decision Trees

# my-classifier :: Row -> String
# consumes a animal, and predicts its species
# fill in the `...` with your splits and leaf nodes!
fun my-classifier(r):
  if r[...] > ...:
    ...
  else:
    ...
  end
end

# You can test out any classifier function using `classify` and `confusion-matrix`
# classify(animals, "species", my-classifier)
# confusion-matrix(animals, "species", my-classifier)

# How does your classifier do on animals it has never seen?
# classify(testing, "species", my-classifier)

# Or let the computer build the tree for you!
tree-2 = build-tree(animals, stats, "species", 2)
tree-3 = build-tree(animals, stats, "species", 3)
tree-4 = build-tree(animals, stats, "species", 4)

#####################################################################
# PART 2: Measuring Similarity

# distance-similarity :: Table, String, List<String> -> Table
# angle-similarity :: Table, String, List<String> -> Table
# Both consume the animals table, the ID of a animal, and the
# columns to use. They produce a table sorted by similarity to that animal.

# distance-similarity(animals, "Scout", stats)
# angle-similarity(animals, "Scout", stats)

#####################################################################
# PART 3: Centroids

# Write a function that consumes a animal and returns the species of the
# closest centroid. Start by computing the centroids!
# Hint: you can filter the animals table to just one species, and then
# compute the mean of each column with mean(table, "column").
# dog-animals = animals.filter({(r): r["species"] == "dog"})
# mean(dog-animals, "friendliness")

#####################################################################
# PART 4: Simple Regression

# lr-plot :: Table, String, String, String -> Image
# consumes a table, the column to use for labels, the explanatory
# variable and the response variable
# lr-plot(animals, "ID", "friendliness", "days-to-adoption")

# fun friendliness-predictor(r): (... * r["friendliness"]) + ... end

#####################################################################
# PART 5: Multiple Regression

# regression-model-fun :: Table, List<String>, String -> (Row -> Number)
# regression-model-code :: Table, List<String>, String -> String
# two-col-fit = regression-model-fun(animals, [list: "friendliness", "age"], "days-to-adoption")
# regression-model-code(animals, [list: "friendliness", "age"], "days-to-adoption")

# How well does it predict the days-to-adoption of animals it has never seen?
# build-column(testing, "predicted", two-col-fit)

#####################################################################
# PART 6: Natural Language

# The words from each animal's adoption bio, with the stop words and punctuation removed
norm-texts = normalize-text-table(bios, "DOC")

# bags-of-words :: A table with one column per word. SPECIES and ID are ignored.
bags = add-bag-cols(norm-texts, "DOC")

# Find the animals whose adoption bio is the most similar to one you choose
# all-cols-similarity(bags, "Tango")

#####################################################################
# PART 7: Language Models

# corpus-of :: String -> String
# consumes a species, and produces all of the adoption bio from that species's
# animals, in lowercase. Keep the punctuation: the model learns where
# sentences end from the periods!
fun corpus-of(species):
  docs = bios.filter({(r): r["SPECIES"] == species}).column("DOC")
  lowercase(docs.join-str(" "))
end

dog-model = stat-lang-model(corpus-of("dog"))
all-model  = stat-lang-model(
  lowercase(bios.column("DOC").join-str(" ")))

# completions(dog-model, "a")
# generate-sentence(dog-model, 50)
# generate-text(dog-model, 50)
