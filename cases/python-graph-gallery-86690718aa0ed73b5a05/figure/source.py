# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/gapminderData.csv'\ndf = pd.read_csv(url)", 'cell-2', 'exec'), globals(), globals())

exec(compile('df["lifeExp"].hist()\n\ndf = pd.read_csv("data/001-python-graph-gallery-86690718aa0ed73b5a05.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('df["lifeExp"].plot(kind=\'hist\')\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('df["lifeExp"].plot.hist()\nplt.show()', 'cell-5', 'exec'), globals(), globals())
