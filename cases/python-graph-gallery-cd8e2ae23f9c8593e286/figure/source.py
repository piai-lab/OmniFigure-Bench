# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.boxplot(x=df["species"], y=df["sepal_length"], linewidth=5)\nplt.show()', 'cell-1', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.boxplot(x=df["species"], y=df["sepal_length"], notch=True)\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.boxplot(x=df["species"], y=df["sepal_length"], width=0.3)\nplt.show()', 'cell-3', 'exec'), globals(), globals())
