# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# libraries\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\n# load data set\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\n# Basic correlogram\nsns.pairplot(df)\nplt.show()', 'cell-1', 'exec'), globals(), globals())
