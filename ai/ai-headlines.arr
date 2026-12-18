use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/ai", "../libraries/core.arr")
import csv as csv

# Headline Lab Starter File
#
# This file defines three tables:
#
#   headlines - the numbers:  ID, section, hype, emotion, formality, punchiness, clicks
#   headline-texts - the words:    ID, SECTION, DOC   (DOC is each headline's headline and subhead)
#   testing - 12 brand-new headlines, with the same columns as headlines.
#             Don't use them to build a model: save them for checking it!
#
# In every table, the ID is the headline's code (like H07) (e.g. "H27").

# Handy list of the four numeric columns, for similarity and regression
stats = [list: "hype", "emotion", "formality", "punchiness"]

# The data lives in the curriculum repository, as CSV files
DATA-URL = "https://raw.githubusercontent.com/bootstrapworld/curriculum/main/lessons/Projects/project-ai-headlines/langs/en-us/resources/"

# load-csv :: String -> Table
# consumes the name of one of the project's CSV files, and produces a table
fun load-csv(file):
  load-table: id, name, section, hype, emotion, formality, punchiness, clicks, headline
    source: csv.csv-table-url(DATA-URL + file, {
        header-row: true,
        infer-content: true
      })
  end
end

raw-headlines = load-csv("headlines.csv")
raw-testing = load-csv("headlines-testing.csv")

# The numbers: the headline's name becomes its ID
headlines = raw-headlines
  .select-columns([list: "name", "section", "hype", "emotion", "formality", "punchiness", "clicks"])
  .rename-column("name", "ID")

testing = raw-testing
  .select-columns([list: "name", "section", "hype", "emotion", "formality", "punchiness", "clicks"])
  .rename-column("name", "ID")

# The words: ID, SECTION, and DOC (the headline's headline)
headline-texts = raw-headlines
  .select-columns([list: "name", "section", "headline"])
  .rename-column("name", "ID")
  .rename-column("section", "SECTION")
  .rename-column("headline", "DOC")

# section-img :: Row -> Image
# given a row from the headlines table, produce an emoji for its section
fun section-img(r):
  if      (r["section"] == "sports"): text("⚽", 20, "black")
  else if (r["section"] == "news"): text("📰", 20, "black")
  else if (r["section"] == "opinion"): text("💬", 20, "black")
  else if (r["section"] == "entertainment"): text("🎭", 20, "black")
  else if (r["section"] == "school-life"): text("🎒", 20, "black")
  end
end

#####################################################################
# PART 0: Meet the Data

# Take a look at the tables, and then make some charts!
# bar-chart(headlines, "section")
# image-dot-plot(headlines, "hype", section-img)

# Define a row from the table
a-row = headlines.filter({(r): r["ID"] == "H27"}).row-n(0)

#####################################################################
# PART 1: Decision Trees

# my-classifier :: Row -> String
# consumes a headline, and predicts its section
# fill in the `...` with your splits and leaf nodes!
fun my-classifier(r):
  if r[...] > ...:
    ...
  else:
    ...
  end
end

# You can test out any classifier function using `classify` and `confusion-matrix`
# classify(headlines, "section", my-classifier)
# confusion-matrix(headlines, "section", my-classifier)

# How does your classifier do on headlines it has never seen?
# classify(testing, "section", my-classifier)

# Or let the computer build the tree for you!
tree-2 = build-tree(headlines, stats, "section", 2)
tree-3 = build-tree(headlines, stats, "section", 3)
tree-4 = build-tree(headlines, stats, "section", 4)

#####################################################################
# PART 2: Measuring Similarity

# distance-similarity :: Table, String, List<String> -> Table
# angle-similarity :: Table, String, List<String> -> Table
# Both consume the headlines table, the ID of a headline, and the
# columns to use. They produce a table sorted by similarity to that headline.

# distance-similarity(headlines, "H71-short", stats)
# angle-similarity(headlines, "H71-short", stats)

#####################################################################
# PART 3: Centroids

# Write a function that consumes a headline and returns the section of the
# closest centroid. Start by computing the centroids!
# Hint: you can filter the headlines table to just one section, and then
# compute the mean of each column with mean(table, "column").
# sports-headlines = headlines.filter({(r): r["section"] == "sports"})
# mean(sports-headlines, "hype")

#####################################################################
# PART 4: Simple Regression

# lr-plot :: Table, String, String, String -> Image
# consumes a table, the column to use for labels, the explanatory
# variable and the response variable
# lr-plot(headlines, "ID", "hype", "clicks")

# fun hype-predictor(r): (... * r["hype"]) + ... end

#####################################################################
# PART 5: Multiple Regression

# regression-model-fun :: Table, List<String>, String -> (Row -> Number)
# regression-model-code :: Table, List<String>, String -> String
# two-col-fit = regression-model-fun(headlines, [list: "hype", "emotion"], "clicks")
# regression-model-code(headlines, [list: "hype", "emotion"], "clicks")

# How well does it predict the clicks of headlines it has never seen?
# build-column(testing, "predicted", two-col-fit)

#####################################################################
# PART 6: Natural Language

# The words from each headline's headline and subhead, with the stop words and punctuation removed
norm-texts = normalize-text-table(headline-texts, "DOC")

# bags-of-words :: A table with one column per word. SECTION and ID are ignored.
bags = add-bag-cols(norm-texts, "DOC")

# Find the headlines whose headline and subhead is the most similar to one you choose
# all-cols-similarity(bags, "H27")

#####################################################################
# PART 7: Language Models

# corpus-of :: String -> String
# consumes a section, and produces all of the headline and subhead from that section's
# headlines, in lowercase. Keep the punctuation: the model learns where
# sentences end from the periods!
fun corpus-of(section):
  docs = headline-texts.filter({(r): r["SECTION"] == section}).column("DOC")
  lowercase(docs.join-str(" "))
end

sports-model = stat-lang-model(corpus-of("sports"))
all-model  = stat-lang-model(
  lowercase(headline-texts.column("DOC").join-str(" ")))

# completions(sports-model, "the")
# generate-sentence(sports-model, 50)
# generate-text(sports-model, 50)
