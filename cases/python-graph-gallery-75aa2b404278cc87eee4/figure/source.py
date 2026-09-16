# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/gapminderData.csv'\ndf = pd.read_csv(url)\n\n# Subset rows for France only\ndf = df[df['country']=='France']", 'cell-2', 'exec'), globals(), globals())

exec(compile('# Create and display the linechart\ndf.plot(x=\'year\',\n               y=\'lifeExp\',\n               kind=\'line\', # (facultative) Default argument\n               grid=True, # Add a grid in the background\n              )\n\ndf = pd.read_csv("data/001-python-graph-gallery-75aa2b404278cc87eee4.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("# Create and display the linechart\ndf['lifeExp'].plot(grid=True)\nplt.show()", 'cell-4', 'exec'), globals(), globals())
