use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/ai", "../libraries/core.arr")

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

creatures =
  table: ID, element, attack, defense, speed, hp, win-rate
    row: "Obsidel", "rock", 69, 87, 29, 79, 69
    row: "Mossar", "grass", 61, 58, 50, 91, 63
    row: "Joltite", "electric", 55, 41, 89, 58, 70
    row: "Flinto", "rock", 66, 90, 31, 78, 62
    row: "Blazey", "fire", 90, 32, 68, 49, 87
    row: "Zapax", "electric", 74, 31, 98, 60, 80
    row: "Pebblet", "rock", 36, 40, 10, 36, 35
    row: "Wattar", "electric", 68, 40, 90, 45, 77
    row: "Scorchy", "fire", 99, 35, 56, 58, 84
    row: "Pebbley", "rock", 64, 95, 29, 76, 59
    row: "Marinaite", "water", 64, 62, 39, 64, 66
    row: "Zapstorm", "electric", 47, 43, 89, 43, 65
    row: "Thunderix", "electric", 69, 42, 86, 49, 74
    row: "Brookel", "water", 61, 64, 54, 57, 64
    row: "Tideoar", "water", 38, 70, 47, 60, 53
    row: "Lagoonite", "water", 43, 78, 51, 69, 54
    row: "Basaltax", "rock", 53, 83, 16, 73, 54
    row: "Sizzleel", "fire", 91, 45, 53, 57, 83
    row: "Aquaus", "water", 54, 58, 47, 71, 57
    row: "Boulderling", "rock", 64, 76, 28, 86, 61
    row: "Boulderon", "rock", 71, 79, 21, 72, 66
    row: "Sproutus", "grass", 53, 57, 38, 92, 59
    row: "Thornite", "grass", 55, 59, 24, 79, 52
    row: "Zaplet", "electric", 24, 22, 44, 22, 40
    row: "Voltrex", "electric", 98, 70, 97, 85, 95
    row: "Dripite", "water", 49, 58, 68, 61, 64
    row: "Cloverix", "grass", 50, 54, 29, 89, 53
    row: "Fernar", "grass", 50, 49, 38, 87, 53
    row: "Daisyling", "grass", 63, 61, 23, 90, 54
    row: "Cindling", "fire", 41, 14, 32, 32, 50
    row: "Splashling", "water", 50, 71, 56, 68, 57
    row: "Cinda", "fire", 93, 8, 59, 55, 81
    row: "Bramblea", "grass", 67, 50, 34, 99, 59
    row: "Staticite", "electric", 57, 34, 88, 38, 76
    row: "Coralix", "water", 45, 63, 51, 72, 56
    row: "Bloomar", "grass", 37, 54, 31, 99, 47
    row: "Willowa", "grass", 46, 68, 39, 84, 49
    row: "Leafite", "grass", 34, 49, 25, 99, 38
    row: "Ashus", "fire", 67, 46, 58, 53, 69
    row: "Graniteon", "rock", 57, 99, 9, 70, 51
    row: "Waveite", "water", 42, 67, 59, 77, 55
    row: "Sparko", "electric", 76, 39, 95, 37, 81
    row: "Rippley", "water", 48, 65, 58, 65, 61
    row: "Dewyo", "water", 61, 59, 57, 70, 68
    row: "Cinderoar", "fire", 82, 29, 63, 65, 82
    row: "Voltix", "electric", 57, 39, 81, 59, 65
    row: "Flashon", "electric", 64, 41, 89, 44, 75
    row: "Slateus", "rock", 71, 77, 7, 62, 64
    row: "Cragon", "rock", 52, 77, 20, 70, 53
    row: "Zipel", "electric", 54, 26, 94, 47, 70
    row: "Ignisax", "fire", 78, 28, 63, 62, 71
    row: "Quartza", "rock", 65, 99, 29, 78, 65
    row: "Petalo", "grass", 40, 50, 34, 86, 50
    row: "Ivyel", "grass", 39, 71, 38, 91, 46
    row: "Pyroel", "fire", 91, 35, 52, 67, 82
    row: "Rocketeer", "rock", 60, 80, 86, 60, 78
    row: "Torchar", "fire", 80, 34, 66, 58, 77
    row: "Charoar", "fire", 70, 43, 68, 54, 75
    row: "Fizzite", "electric", 76, 32, 85, 55, 82
    row: "Magmaix", "fire", 83, 37, 72, 68, 87
    row: "Kelpa", "water", 42, 58, 51, 71, 52
    row: "Stonea", "rock", 56, 92, 14, 85, 52
  end

testing =
  table: ID, element, attack, defense, speed, hp, win-rate
    row: "Aquor", "water", 57, 71, 52, 74, 66
    row: "Cloverel", "grass", 37, 67, 52, 90, 49
    row: "Magmora", "fire", 74, 45, 69, 54, 79
    row: "Stonehorn", "rock", 70, 90, 19, 65, 62
    row: "Leafoon", "grass", 27, 50, 37, 99, 44
    row: "Cliffang", "rock", 74, 96, 20, 61, 67
    row: "Cragnor", "rock", 62, 86, 26, 71, 65
    row: "Boltaro", "electric", 74, 19, 99, 59, 82
    row: "Emberon", "fire", 71, 34, 68, 55, 75
    row: "Wattling", "electric", 76, 36, 84, 58, 75
    row: "Brookfin", "water", 49, 63, 57, 62, 61
    row: "Dripfin", "water", 50, 62, 40, 91, 62
  end

texts =
  table: ID, ELEMENT, DOC
    row: "Obsidel", "rock", "Found near an old quarry. It has a pair of crystal horns. It hides by looking just like a boulder. It is shy but friendly once it knows you."
    row: "Mossar", "grass", "Found near a hidden garden. It has leaves that sway in the breeze. It naps in the sun all afternoon. Be careful when you meet it."
    row: "Joltite", "electric", "Found near a thunderstorm. It has paws that spark on the ground. It runs in circles when a storm is near. Trainers say it is very loyal."
    row: "Flinto", "rock", "Found near an old quarry. It has a back covered in heavy stones. It digs tunnels through solid stone. Nobody knows how old it is."
    row: "Blazey", "fire", "Found near a scorched desert. It has a mane of living flame. It warms itself on hot rocks. It is shy but friendly once it knows you."
    row: "Zapax", "electric", "Found near a tall mountain peak. It has a tail like a bolt of lightning. It zips away before anyone can see it. Be careful when you meet it."
    row: "Pebblet", "rock", "Found near a rocky cliff. It has a back covered in heavy stones. It sleeps for years without moving. Trainers say it is very loyal."
    row: "Wattar", "electric", "Found near a stormy plain. It has antennae that hum with power. It charges up and lights the sky. It is rarely seen in the wild."
    row: "Scorchy", "fire", "Found near a scorched desert. It has a mane of living flame. Its fire grows brighter when it is angry. Trainers say it is very loyal."
    row: "Pebbley", "rock", "Found near a rocky cliff. It has a pair of crystal horns. It hides by looking just like a boulder. It is rarely seen in the wild."
    row: "Marinaite", "water", "Found near a coral reef. It has a shell as smooth as a river stone. It can stay under the waves for a whole day. It is rarely seen in the wild."
    row: "Zapstorm", "electric", "Found near a tall mountain peak. It has antennae that hum with power. It gives a tiny shock to anyone who touches it. It is rarely seen in the wild."
    row: "Thunderix", "electric", "Found near a thunderstorm. It has antennae that hum with power. It runs in circles when a storm is near. Nobody knows how old it is."
    row: "Brookel", "water", "Found near a deep ocean trench. It has a shell as smooth as a river stone. It can stay under the waves for a whole day. Be careful when you meet it."
    row: "Tideoar", "water", "Found near a coral reef. It has fins that shimmer like wet glass. It sings to the tide at night. Trainers say it is very loyal."
    row: "Lagoonite", "water", "Found near a coral reef. It has a shell as smooth as a river stone. It sings to the tide at night. It is rarely seen in the wild."
    row: "Basaltax", "rock", "Found near the side of a mountain. It has a pair of crystal horns. It rolls down hills to scare off enemies. It is rarely seen in the wild."
    row: "Sizzleel", "fire", "Found near a scorched desert. It has a mane of living flame. It warms itself on hot rocks. It is rarely seen in the wild."
    row: "Aquaus", "water", "Found near a quiet lake. It has gills that glow in the dark water. It splashes anyone who gets too close. Trainers say it is very loyal."
    row: "Boulderling", "rock", "Found near a rocky cliff. It has fists like boulders. It rolls down hills to scare off enemies. Be careful when you meet it."
    row: "Boulderon", "rock", "Found near the side of a mountain. It has a pair of crystal horns. It digs tunnels through solid stone. Nobody knows how old it is."
    row: "Sproutus", "grass", "Found near a deep forest. It has leaves that sway in the breeze. It grows a new leaf every spring. It is shy but friendly once it knows you."
    row: "Thornite", "grass", "Found near a sunny meadow. It has vines that wrap around its legs. It grows a new leaf every spring. Trainers say it is very loyal."
    row: "Zaplet", "electric", "Found near a thunderstorm. It has antennae that hum with power. It zips away before anyone can see it. Be careful when you meet it."
    row: "Voltrex", "electric", "Found near a thunderstorm. It has a tail like a bolt of lightning. It charges up and lights the sky. Nobody knows how old it is."
    row: "Dripite", "water", "Found near a coral reef. It has gills that glow in the dark water. It sings to the tide at night. It is shy but friendly once it knows you."
    row: "Cloverix", "grass", "Found near a hidden garden. It has vines that wrap around its legs. It grows a new leaf every spring. Nobody knows how old it is."
    row: "Fernar", "grass", "Found near a hidden garden. It has vines that wrap around its legs. It heals the plants around it. It is rarely seen in the wild."
    row: "Daisyling", "grass", "Found near a mossy swamp. It has a bud that smells like honey. It naps in the sun all afternoon. It is rarely seen in the wild."
    row: "Cindling", "fire", "Found near a scorched desert. It has a tail that burns like a torch. Its fire grows brighter when it is angry. Nobody knows how old it is."
    row: "Splashling", "water", "Found near a quiet lake. It has gills that glow in the dark water. It can stay under the waves for a whole day. It is rarely seen in the wild."
    row: "Cinda", "fire", "Found near a lava cave. It has eyes that glow like embers. Its fire grows brighter when it is angry. Trainers say it is very loyal."
    row: "Bramblea", "grass", "Found near a sunny meadow. It has a bud that smells like honey. It heals the plants around it. Be careful when you meet it."
    row: "Staticite", "electric", "Found near a stormy plain. It has fur that crackles with sparks. It charges up and lights the sky. Be careful when you meet it."
    row: "Coralix", "water", "Found near a quiet lake. It has a shell as smooth as a river stone. It glides through the water without a sound. Be careful when you meet it."
    row: "Bloomar", "grass", "Found near a sunny meadow. It has leaves that sway in the breeze. It grows a new leaf every spring. Trainers say it is very loyal."
    row: "Willowa", "grass", "Found near a mossy swamp. It has vines that wrap around its legs. It naps in the sun all afternoon. Trainers say it is very loyal."
    row: "Leafite", "grass", "Found near a deep forest. It has leaves that sway in the breeze. It heals the plants around it. Trainers say it is very loyal."
    row: "Ashus", "fire", "Found near an ash field. It has scales as hot as coal. It melts snow wherever it walks. It is rarely seen in the wild."
    row: "Graniteon", "rock", "Found near the side of a mountain. It has skin as hard as granite. It rolls down hills to scare off enemies. It is shy but friendly once it knows you."
    row: "Waveite", "water", "Found near a quiet lake. It has a long tail that ripples like a wave. It glides through the water without a sound. Be careful when you meet it."
    row: "Sparko", "electric", "Found near a tall mountain peak. It has fur that crackles with sparks. It zips away before anyone can see it. Trainers say it is very loyal."
    row: "Rippley", "water", "Found near a quiet lake. It has fins that shimmer like wet glass. It sings to the tide at night. Nobody knows how old it is."
    row: "Dewyo", "water", "Found near a rushing river. It has gills that glow in the dark water. It can stay under the waves for a whole day. It is shy but friendly once it knows you."
    row: "Cinderoar", "fire", "Found near an ash field. It has a mane of living flame. It warms itself on hot rocks. Nobody knows how old it is."
    row: "Voltix", "electric", "Found near a tall mountain peak. It has a tail like a bolt of lightning. It charges up and lights the sky. It is shy but friendly once it knows you."
    row: "Flashon", "electric", "Found near a tall mountain peak. It has a tail like a bolt of lightning. It zips away before anyone can see it. Trainers say it is very loyal."
    row: "Slateus", "rock", "Found near a rocky cliff. It has a back covered in heavy stones. It rolls down hills to scare off enemies. Nobody knows how old it is."
    row: "Cragon", "rock", "Found near an old quarry. It has fists like boulders. It sleeps for years without moving. Be careful when you meet it."
    row: "Zipel", "electric", "Found near a thunderstorm. It has antennae that hum with power. It runs in circles when a storm is near. It is shy but friendly once it knows you."
    row: "Ignisax", "fire", "Found near the rim of a volcano. It has eyes that glow like embers. It warms itself on hot rocks. It is shy but friendly once it knows you."
    row: "Quartza", "rock", "Found near an old quarry. It has a pair of crystal horns. It rolls down hills to scare off enemies. Trainers say it is very loyal."
    row: "Petalo", "grass", "Found near a deep forest. It has vines that wrap around its legs. It blends in with the bushes when it is scared. Be careful when you meet it."
    row: "Ivyel", "grass", "Found near a mossy swamp. It has a bud that smells like honey. It blends in with the bushes when it is scared. It is shy but friendly once it knows you."
    row: "Pyroel", "fire", "Found near a lava cave. It has a mane of living flame. Its fire grows brighter when it is angry. Be careful when you meet it."
    row: "Rocketeer", "rock", "Found near a rocky cliff. It has fists like boulders. It rolls down hills to scare off enemies. It is rarely seen in the wild."
    row: "Torchar", "fire", "Found near the rim of a volcano. It has a tail that burns like a torch. It melts snow wherever it walks. It is shy but friendly once it knows you."
    row: "Charoar", "fire", "Found near a scorched desert. It has a mane of living flame. It melts snow wherever it walks. Nobody knows how old it is."
    row: "Fizzite", "electric", "Found near a tall mountain peak. It has fur that crackles with sparks. It gives a tiny shock to anyone who touches it. It is rarely seen in the wild."
    row: "Magmaix", "fire", "Found near a scorched desert. It has eyes that glow like embers. It roars and sparks fly from its mouth. Nobody knows how old it is."
    row: "Kelpa", "water", "Found near a coral reef. It has a long tail that ripples like a wave. It sings to the tide at night. It is rarely seen in the wild."
    row: "Stonea", "rock", "Found near an old quarry. It has skin as hard as granite. It rolls down hills to scare off enemies. It is shy but friendly once it knows you."
  end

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
# creatures, in lowercase and without punctuation
fun corpus-of(element):
  docs = texts.filter({(r): r["ELEMENT"] == element}).column("DOC")
  lowercase(remove-punct(docs.join-str(" ")))
end

fire-model = stat-lang-model(corpus-of("fire"))
all-model  = stat-lang-model(
  lowercase(remove-punct(texts.column("DOC").join-str(" "))))

# completions(fire-model, "it")
# generate-text(fire-model, 1)
