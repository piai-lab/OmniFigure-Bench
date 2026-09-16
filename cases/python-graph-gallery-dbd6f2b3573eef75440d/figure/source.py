# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import seaborn as sns\nimport matplotlib.pyplot as plt\nimport pandas as pd', 'cell-1', 'exec'), globals(), globals())

exec(compile("path = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/iris.csv'\ndf = pd.read_csv(path)\ndf.head()", 'cell-2', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-dbd6f2b3573eef75440d.gz", compression="gzip")\n\nsns.scatterplot(x=df["sepal_length"], y=df["sepal_width"])\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.scatterplot(data=df, x="sepal_length", y="sepal_width")\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('sns.scatterplot(\n    x=df["sepal_length"],\n    y=df["sepal_width"],\n    color="red",\n    edgecolor="darkred",\n    alpha=0.6,\n    s=200\n)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
