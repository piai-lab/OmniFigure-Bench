# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\n# Make boxplot for one group only\nsns.violinplot(y=df["sepal_length"])\nplt.show()', 'cell-1', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\n# plot\nsns.violinplot(x=df["species"], y=df["sepal_length"])\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\n# plot\nsns.violinplot(data=df.iloc[:, 0:2])\nplt.show()', 'cell-3', 'exec'), globals(), globals())
