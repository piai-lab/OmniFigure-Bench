# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt\nimport seaborn as sns', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-iris.gz", compression="gzip")', 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.set_style("white")\nsns.kdeplot(x=df.sepal_width, y=df.sepal_length)\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.set_style("white")\nsns.kdeplot(x=df.sepal_width, y=df.sepal_length, cmap="Reds", fill=True)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('sns.set_style("white")\nsns.kdeplot(x=df.sepal_width, y=df.sepal_length,\n            cmap="Blues", fill=True, bw_adjust=0.5)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
