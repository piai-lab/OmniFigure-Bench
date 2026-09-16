# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nfrom plotnine import *', 'cell-1', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/iris.csv'\ndf = pd.read_csv(url)", 'cell-2', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='sepal_length', y='sepal_width')) +\n    geom_point(size=4)\n)", 'cell-3', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='sepal_length', y='sepal_width')) +\n    geom_point(shape='d', size=4)\n)", 'cell-4', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='sepal_length', y='sepal_width')) +\n    geom_point(alpha=0.3, size=4)\n)", 'cell-5', 'exec'), globals(), globals())

exec(compile('(\nggplot(df, aes(x=\'sepal_length\', y=\'sepal_width\')) +\n    geom_point(color=\'black\', fill=\'lightblue\', size=4)\n)\n\ndf = pd.read_csv("data/001-python-graph-gallery-7dd6c1a7e24bc1888b8e.gz", compression="gzip")', 'cell-6', 'exec'), globals(), globals())
