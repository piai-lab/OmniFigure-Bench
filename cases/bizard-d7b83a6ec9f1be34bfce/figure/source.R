sessioninfo::session_info("attached")

edges <- read.csv("data/communication.csv", check.names = FALSE)
ggplot2::ggplot(edges, ggplot2::aes(x = receiver, y = sender, fill = weight)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.4) +
  ggplot2::scale_fill_gradient(low = "white", high = "#b74147", name = "Weight") +
  ggplot2::theme_minimal(base_size = 11) +
  ggplot2::theme(
    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
    panel.grid = ggplot2::element_blank(),
    plot.title = ggplot2::element_text(size = 13, face = "bold", hjust = 0.5)
  ) +
  ggplot2::labs(
    title = "Cell-Cell Communication Heatmap",
    x = "Receiver",
    y = "Sender"
  )
