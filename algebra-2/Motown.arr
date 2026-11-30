use context url-file("https://raw.githubusercontent.com/bootstrapworld/starter-files/main/algebra-2", "../libraries/core.arr")


#########################################################
# This dataset includes the 50 Motown Hits that stayed on the charts for the longest number of weeks

motown-sheet = load-spreadsheet(
"https://docs.google.com/spreadsheets/d/1GuOyqPsYBuRuI66h3LvLxNpaaF3lRBW1mhj-cToqu2o/")

# load the 'motown' sheet as a table
motown-table = 
  load-table: 
    rank,           # rank by most time spent on the chart
    song, 
    performer,	
    debut-year,     # first year on chart
    first-date,     # first date the song appeared on the chart
    last-date,      # last date the song appeared on the chart
    weeks,          # weeks on chart
    peak-position,  # highest rank achieved on the chart
    is-og,          # this is the original recording
    wrote-it,       # the performer helped write the song
    times-covered,  # how many times a cover of this song has been recorded since the hit
    writers         # song-writing team credit
    source: motown-sheet.sheet-by-name("motown-hits", true)
end

# Complete these function definitions using your best visual fits in Desmos

fun exponential-motown(x):  (... * expt(..., (~1 * x))) + ... end

fun logarithmic-motown(x): ... - (... * log(x)) end

# Define a transformation function g(r), 
# which takes the log of a row's pc-gdp column

# g :: Row -> Number
# Consumes a Row for a country, and produces the log of the pc-gdp
fun g(r): log(r["rank"]) end

# build a new table, adding a column by transforming pc-gdp-in-thousands
motown-transformed = build-column(motown-table, "log(rank)", g)

# Use what you learn from running linear regression on motown-transformed to define a new logarithmic function
fun motown(x): ... - (... * log(x)) end