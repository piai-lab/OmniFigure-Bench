sessioninfo::session_info("attached")

edges <- read.csv("data/communication.csv", check.names = FALSE)
cell_types <- unique(edges$sender)
net_weight <- xtabs(weight ~ sender + receiver, data = edges)

circlize::chordDiagram(
  net_weight,
  transparency = 0.4,
  annotationTrack = "grid",
  preAllocateTracks = 1
)
circlize::circos.trackPlotRegion(
  track.index = 1,
  panel.fun = function(x, y) {
    circlize::circos.text(
      circlize::CELL_META$xcenter,
      circlize::CELL_META$ylim[1] + 0.1,
      circlize::CELL_META$sector.index,
      facing = "clockwise",
      niceFacing = TRUE,
      adj = c(0, 0.5),
      cex = 0.7
    )
  },
  bg.border = NA
)
title("Cell-Cell Communication (Chord Diagram)")
circlize::circos.clear()
