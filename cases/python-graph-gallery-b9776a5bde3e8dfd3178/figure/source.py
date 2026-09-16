# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt\nimport seaborn as sns\n\n\ndf = pd.read_csv("data/001-python-graph-gallery-b9776a5bde3e8dfd3178.gz", compression="gzip")\n\nsns.set_style("darkgrid")', 'cell-1', 'exec'), globals(), globals())

exec(compile("path = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/iris.csv'\ndf = pd.read_csv(path)\ndf.head()", 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.lmplot(\n    x="sepal_length",\n    y="sepal_width",\n    data=df,\n    hue="species",\n)\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.lmplot(\n    x="sepal_length",\n    y="sepal_width",\n    data=df,\n    hue="species",\n    col="species"\n)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('import numpy as np\ndf["other_column"] = np.random.choice([\'A\', \'B\', \'C\', \'D\'], size=len(df))\n\nsns.lmplot(\n    x="sepal_length",\n    y="sepal_width",\n    data=df,\n    hue="species",\n    col="other_column",\n    col_wrap=2 # maximum of 2 columns\n)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
