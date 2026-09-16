# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('# import dataset\ndf = pd.read_csv("data/001-5_OneCatSevNumOrdered.csv.gz")\ndf.head()', 'cell-2', 'exec'), globals(), globals())

exec(compile('# filter data\ndf = df.loc[(df.name=="Ashley") | (df.name=="Amanda")]\ndf = df.loc[(df.sex=="F") & (df.year>1970)]\ndf = pd.pivot_table(df, values=\'n\', index=[\'year\'], columns=[\'name\'])\n\ndf.head()', 'cell-3', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/002-python-graph-gallery-6aa21fc9168ff1cc9dd0.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(8, 6))\n\n# plot the connected scatterplot\nax.plot(df.Amanda, df.Ashley, linestyle=\'-\', marker=\'o\')\n\n# x axis label\nplt.xlabel(\'Amanda\')\n\n# y axis label\nplt.ylabel(\'Ashley\')\n\n# show the graph\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile("fig, ax = plt.subplots(figsize=(8, 6))\n\n# plot the connected scatterplot\nax.plot(df.Amanda, df.Ashley, linestyle='-', marker='o')\n\n# add annotations in every 3 data points with a loop\nfor line in range(0, df.shape[0], 3):\n     ax.annotate(\n          df.index[line], \n          (df.Amanda.iloc[line], df.Ashley.iloc[line]+1000) ,\n          va='bottom',\n          ha='center'\n     )\n\n# labels and display\nplt.xlabel('Amanda')\nplt.ylabel('Ashley')\nplt.show()", 'cell-5', 'exec'), globals(), globals())
