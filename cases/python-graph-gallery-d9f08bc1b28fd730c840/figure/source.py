# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport seaborn as sns\nimport matplotlib.pyplot as plt\nimport numpy as np', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-iris.gz", compression="gzip")', 'cell-2', 'exec'), globals(), globals())

exec(compile('# calculate medians and number of observations\nmedians = df.groupby([\'species\'])[\'sepal_length\'].median().values\nnobs = df[\'species\'].value_counts().values\nnobs = [str(x) for x in nobs.tolist()]\nnobs = ["n: " + i for i in nobs]\n\nsns.set_theme(style="darkgrid")\nax = sns.violinplot(x="species", y="sepal_length", data=df)\n\n# Add text to the figure\npos = range(len(nobs))\nfor tick, label in zip(pos, ax.get_xticklabels()):\n   ax.text(pos[tick], medians[tick] + 2, nobs[tick],\n            horizontalalignment=\'center\',\n            size=\'small\',\n            color=\'black\')\nplt.show()', 'cell-3', 'exec'), globals(), globals())
