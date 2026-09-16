sessioninfo::session_info("attached")

chick_new <- read.csv("data/chickweight.csv", check.names = FALSE)

streamgraph::streamgraph(
  chick_new,
  key = "Chick",
  value = "weight",
  date = "Time",
  height = "300px",
  width = "1000px"
)
