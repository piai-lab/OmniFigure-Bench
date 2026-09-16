# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/gapminderData.csv'\ndf = pd.read_csv(url)", 'cell-2', 'exec'), globals(), globals())

exec(compile('df.plot.scatter(\'lifeExp\', # x-axis\n                \'gdpPercap\', # y-axis\n                grid=True, # Add a grid in the background\n               )\n\ndf = pd.read_csv("data/001-python-graph-gallery-786f09728eccee347d3d.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("df.plot('lifeExp', # x-axis\n        'gdpPercap', # y-axis\n        kind='scatter', # type of chart\n        grid=True, # Add a grid in the background\n       )\nplt.show()", 'cell-4', 'exec'), globals(), globals())
