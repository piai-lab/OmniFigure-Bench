# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport seaborn as sns\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-iris.gz", compression="gzip")', 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\nsns.boxplot(y=df["sepal_length"])\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\nsns.boxplot(x=df["species"], y=df["sepal_length"])\nplt.show()', 'cell-4', 'exec'), globals(), globals())
