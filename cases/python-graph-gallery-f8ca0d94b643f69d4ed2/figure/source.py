# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile("import matplotlib.pyplot as plt\nimport seaborn as sns\nimport pandas as pd\n\ngapminder = pd.read_csv(\n    'data/001-gapminderData.csv.gz'\n)\ndata = gapminder.loc[gapminder.year == 2007]", 'cell-1', 'exec'), globals(), globals())

exec(compile('gapminder = pd.read_csv("data/002-python-graph-gallery-f8ca0d94b643f69d4ed2.gz", compression="gzip")\n\nsns.set_theme(style="darkgrid")\n\n# use the scatterplot function to build the bubble map\nsns.scatterplot(\n    data=data,\n    x="gdpPercap",\n    y="lifeExp",\n    size="pop",\n    legend=False,\n    sizes=(20, 2000)\n)\n\n# show the graph\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\n\n# use the scatterplot function\nmin, max = 20, 800\nsns.scatterplot(\n    data=data,\n    x="gdpPercap",\n    y="lifeExp",\n    size="pop",\n    alpha=0.5,\n    sizes=(min, max),\n)\n\n# show the graph\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\n\n# use the scatterplot function\nsns.scatterplot(\n    data=data,\n    x="gdpPercap",\n    y="lifeExp",\n    size="pop",\n    hue="continent",\n    alpha=0.5,\n    sizes=(20, 400)\n)\n\n# show the graph\nplt.show()', 'cell-4', 'exec'), globals(), globals())
