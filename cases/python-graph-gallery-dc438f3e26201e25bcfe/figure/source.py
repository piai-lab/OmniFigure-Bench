# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\nsns\n\nsns.histplot(data=df, x="sepal_length")\nplt.show()', 'cell-1', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n# set a grey background (use sns.set_theme() if seaborn version 0.11.0 or above, set otherwise) \nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.histplot(data=df, x="sepal_length", kde=True)\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.displot(df["sepal_length"])\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('# libraries & dataset\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nsns.set_theme(style="darkgrid")\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\nsns.histplot(data=df, x="sepal_length", bins=20)\nplt.show()', 'cell-4', 'exec'), globals(), globals())
