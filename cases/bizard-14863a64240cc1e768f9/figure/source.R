# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# UpSetR can accept three formats of data. The first is a list with named vectors (see listInput variable), the second is an expression vector (see expressionInput variable), and the third is a data frame consisting of 0,1 (see movies and mutations variables)
# Reading CSV data
# The list format requires each vector in the list to be a set. UpSetR requires each set to be named, and the elements in the vector are members of the corresponding set. When using the upset function to draw, you need to use the fromList function to convert the list data format.
listInput <- list(one = c(1, 2, 3, 5, 7, 8, 11, 12, 13), two = c(1, 2, 4, 5, 10), three = c(1, 5, 6, 7, 8, 9, 10, 12, 13))
# The expression format accepts a vector of expressions. The elements of the expression vector are the names of the sets in the intersection (separated by &), and the numeric elements in the intersection. When using the upset function to draw, you need to use the fromExpression function to convert the list data format.
expressionInput <- c(one = 2, two = 1, three = 2, `one&two` = 1, `one&three` = 4, `two&three` = 1, `one&two&three` = 2)

# In the data frame format, each column is a set and each row is an element. The data frame is required to consist of 0 and 1, which respectively indicate whether the element exists in the set. When a column has a value other than 0 or 1, the column is considered to be an attribute of the element.
movies <- read.csv( "data/002-movies.csv.gz", header=T, sep=";" )
mutations <- read.csv( "data/003-mutations.csv.gz", header=T, sep = ",")

#| label: fig-2.2color
#| fig-cap: "Upset plot color setting"
#| out.width: "95%"
#| warning: false
#| message: false

upset(mutations,
      shade.color = "#4C4C4C", # Color of the intersection matrix point shadow
      matrix.color = "#067522", # Colors of points and lines in the matrix
      main.bar.color = "#3E7B92", # Color of the histogram of the number of intersection elements
      sets.bar.color = "#C9AE42" # Color of the collection quantity bar chart
)