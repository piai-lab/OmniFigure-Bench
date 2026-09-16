# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport numpy as np\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('x = pd.read_csv("data/001-python-graph-gallery-e0e2a0d35a4dd6339fff.gz", compression="gzip")\n\nplt.bar(\n   height=[50, 70, 30],\n   x=[\'Group A\', \'Group B\', \'Group C\'],\n   hatch=[\'*\', \'O\', \'+\'],\n   color=[\'darkred\', \'lightgreen\', \'skyblue\']\n)\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile("x = np.linspace(0, 10, 100)\ny = np.sin(x)\n\nplt.plot(\n   x, y,\n   color='darkred',\n)\nplt.fill_between(\n   x, y,\n   color='red',\n   hatch='///',\n   alpha=0.4,\n   edgecolor='black'\n)\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile("x = np.random.normal(0, 1, 10000)\n\nplt.hist(\n   x,\n   bins=100,\n   color='lightblue',\n   edgecolor='black',\n   hatch='*',\n   linewidth=.2\n)\nplt.show()", 'cell-4', 'exec'), globals(), globals())

exec(compile("url = 'https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/iris.csv'\ndf = pd.read_csv(url)\ngrouped = df.groupby('species')['sepal_length']\n\n# Init a figure and axes\nfig, ax = plt.subplots(figsize=(8, 8))\n\n# Create the plot with different colors for each group\nboxplot = ax.boxplot(\n    x=[group.values for name, group in grouped],\n    labels=grouped.groups.keys(),\n    patch_artist=True,\n)\n\n# Define colors for each group\ncolors = ['orange', 'purple', 'green']\nhatchs = ['*', 'O', '//']\n\n# Assign colors to each box in the boxplot\nfor box, color, hatch in zip(boxplot['boxes'], colors, hatchs):\n    box.set_facecolor(color)\n    box.set(hatch=hatch)\n\n# Display it\nplt.show()", 'cell-5', 'exec'), globals(), globals())
