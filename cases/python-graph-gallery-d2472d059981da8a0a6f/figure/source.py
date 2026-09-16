# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/gapminderData.csv'\ndf = pd.read_csv(url)", 'cell-2', 'exec'), globals(), globals())

exec(compile('df["lifeExp"].hist()\n\ndf = pd.read_csv("data/001-python-graph-gallery-d2472d059981da8a0a6f.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('# Plot the histogram with a reference line\nax = df["lifeExp"].hist(grid=False)\nax.axhline(y=100, color=\'black\', linestyle=\'--\')\n\n# Show the plot\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('ax = df["lifeExp"].hist(grid=False, # Remove grid\n                        xlabelsize=10, # Change size of labels on the x-axis\n                        ylabelsize=12, # Change size of labels on the y-axis\n                       )\n\n# Add a bold title (\'\\n\' allow us to jump rows)\nax.set_title(\'Distribution of \\nthe life expectancy\',\n             weight=\'bold\') \n\n# Add label names\nax.set_xlabel(\'Life Expectancy\')\nax.set_ylabel(\'Frequency\')\n\n# Show the plot\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('ax = df["lifeExp"].hist(grid=False, # Remove grid\n                        xlabelsize=10, # Change size of labels on the x-axis\n                        ylabelsize=12, # Change size of labels on the y-axis\n                        bins=20, # Number of bins\n                        edgecolor=\'black\', # Color of the border\n                        color=\'orange\', # Color of the bins\n                        rwidth=0.8 # Space between bins\n                       )\n\n# Add a bold title (\'\\n\' allow us to jump rows)\nax.set_title(\'Distribution of \\nthe life expectancy\',\n             weight=\'bold\') \n\n# Add label names\nax.set_xlabel(\'Life Expectancy\')\nax.set_ylabel(\'Frequency\')\n\n# Show the plot\nplt.show()', 'cell-6', 'exec'), globals(), globals())
