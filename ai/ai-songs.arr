use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/ai", "../libraries/core.arr")
import csv as csv

# Song Library Starter File
#
# This file defines three tables:
#
#   songs - the numbers:  ID, genre, energy, danceability, loudness, acousticness, streams
#   lyrics - the words:    ID, GENRE, DOC   (DOC is each song's lyrics)
#   testing - 12 brand-new songs, with the same columns as songs.
#             Don't use them to build a model: save them for checking it!
#
# In every table, the ID is the song's title (e.g. "Starlight Dream").

# Handy list of the four numeric columns, for similarity and regression
stats = [list: "energy", "danceability", "loudness", "acousticness"]

# The data lives in the curriculum repository, as CSV files
DATA-URL = "https://raw.githubusercontent.com/bootstrapworld/curriculum/main/lessons/Projects/project-ai-song-library/langs/en-us/resources/"

# load-csv :: String -> Table
# consumes the name of one of the project's CSV files, and produces a table
fun load-csv(file):
  load-table: id, name, genre, energy, danceability, loudness, acousticness, streams, lyrics
    source: csv.csv-table-url(DATA-URL + file, {
        header-row: true,
        infer-content: true
      })
  end
end

raw-songs = load-csv("songs.csv")
raw-testing = load-csv("songs-testing.csv")

# The numbers: the song's name becomes its ID
songs = raw-songs
  .select-columns([list: "name", "genre", "energy", "danceability", "loudness", "acousticness", "streams"])
  .rename-column("name", "ID")

testing = raw-testing
  .select-columns([list: "name", "genre", "energy", "danceability", "loudness", "acousticness", "streams"])
  .rename-column("name", "ID")

# The words: ID, GENRE, and DOC (the song's lyrics)
lyrics = raw-songs
  .select-columns([list: "name", "genre", "lyrics"])
  .rename-column("name", "ID")
  .rename-column("genre", "GENRE")
  .rename-column("lyrics", "DOC")

# genre-img :: Row -> Image
# given a row from the songs table, produce an emoji for its genre
fun genre-img(r):
  if      (r["genre"] == "pop"): text("🎤", 20, "black")
  else if (r["genre"] == "rock"): text("🎸", 20, "black")
  else if (r["genre"] == "hip-hop"): text("🎧", 20, "black")
  else if (r["genre"] == "electronic"): text("🎹", 20, "black")
  else if (r["genre"] == "folk"): text("🌾", 20, "black")
  end
end

#####################################################################
# PART 0: Meet the Data

# Take a look at the tables, and then make some charts!
# bar-chart(songs, "genre")
# image-dot-plot(songs, "danceability", genre-img)

# Define a row from the table
a-row = songs.filter({(r): r["ID"] == "Starlight Dream"}).row-n(0)

#####################################################################
# PART 1: Decision Trees

# my-classifier :: Row -> String
# consumes a song, and predicts its genre
# fill in the `...` with your splits and leaf nodes!
fun my-classifier(r):
  if r[...] > ...:
    ...
  else:
    ...
  end
end

# You can test out any classifier function using `classify` and `confusion-matrix`
# classify(songs, "genre", my-classifier)
# confusion-matrix(songs, "genre", my-classifier)

# How does your classifier do on songs it has never seen?
# classify(testing, "genre", my-classifier)

# Or let the computer build the tree for you!
tree-2 = build-tree(songs, stats, "genre", 2)
tree-3 = build-tree(songs, stats, "genre", 3)
tree-4 = build-tree(songs, stats, "genre", 4)

#####################################################################
# PART 2: Measuring Similarity

# distance-similarity :: Table, String, List<String> -> Table
# angle-similarity :: Table, String, List<String> -> Table
# Both consume the songs table, the ID of a song, and the
# columns to use. They produce a table sorted by similarity to that song.

# distance-similarity(songs, "Glitter Rush (Demo)", stats)
# angle-similarity(songs, "Glitter Rush (Demo)", stats)

#####################################################################
# PART 3: Centroids

# Write a function that consumes a song and returns the genre of the
# closest centroid. Start by computing the centroids!
# Hint: you can filter the songs table to just one genre, and then
# compute the mean of each column with mean(table, "column").
# rock-songs = songs.filter({(r): r["genre"] == "rock"})
# mean(rock-songs, "danceability")

#####################################################################
# PART 4: Simple Regression

# lr-plot :: Table, String, String, String -> Image
# consumes a table, the column to use for labels, the explanatory
# variable and the response variable
# lr-plot(songs, "ID", "danceability", "streams")

# fun danceability-predictor(r): (... * r["danceability"]) + ... end

#####################################################################
# PART 5: Multiple Regression

# regression-model-fun :: Table, List<String>, String -> (Row -> Number)
# regression-model-code :: Table, List<String>, String -> String
# two-col-fit = regression-model-fun(songs, [list: "danceability", "energy"], "streams")
# regression-model-code(songs, [list: "danceability", "energy"], "streams")

# How well does it predict the streams of songs it has never seen?
# build-column(testing, "predicted", two-col-fit)

#####################################################################
# PART 6: Natural Language

# The words from each song's lyrics, with the stop words and punctuation removed
norm-texts = normalize-text-table(lyrics, "DOC")

# bags-of-words :: A table with one column per word. GENRE and ID are ignored.
bags = add-bag-cols(norm-texts, "DOC")

# Find the songs whose lyrics is the most similar to one you choose
# all-cols-similarity(bags, "Starlight Dream")

#####################################################################
# PART 7: Language Models

# corpus-of :: String -> String
# consumes a genre, and produces all of the lyrics from that genre's
# songs, in lowercase. Keep the punctuation: the model learns where
# sentences end from the periods!
fun corpus-of(genre):
  docs = lyrics.filter({(r): r["GENRE"] == genre}).column("DOC")
  lowercase(docs.join-str(" "))
end

rock-model = stat-lang-model(corpus-of("rock"))
all-model  = stat-lang-model(
  lowercase(lyrics.column("DOC").join-str(" ")))

# completions(rock-model, "the")
# generate-sentence(rock-model, 50)
# generate-text(rock-model, 50)
