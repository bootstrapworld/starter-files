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

fun g(x): 19.283 - (3.538 * log(x)) end

bar-chart(motown-table, "wrote-it")
bar-chart(motown-table, "is-og")
box-plot(motown-table, "times-covered")
pie-chart(motown-table, "writers")
box-plot(motown-table, "weeks")