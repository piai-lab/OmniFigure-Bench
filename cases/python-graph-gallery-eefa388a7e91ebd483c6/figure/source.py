# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nimport pandas as pd', 'cell-1', 'exec'), globals(), globals())

exec(compile("height = [3, 12, 5, 18, 45]\nbars = ('A', 'B', 'C', 'D', 'E')\n\ndf = pd.DataFrame({'height': height,\n                   'bars': bars})", 'cell-2', 'exec'), globals(), globals())

exec(compile('color = (0.2, # redness\n         0.4, # greenness\n         0.2, # blueness\n         0.6 # transparency\n         ) \n\n# Create bars\n\ndf = pd.read_csv("data/001-python-graph-gallery-eefa388a7e91ebd483c6.gz", compression="gzip")\n\nfig, ax = plt.subplots()\nax.bar(df[\'bars\'], df[\'height\'],\n       color=color)\n\n# Show graph\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("color = ['lightblue', 'blue', 'purple', 'red', 'black']\n\n# Create bars\nfig, ax = plt.subplots()\nax.bar(df['bars'], df['height'],\n       color=color)\n\n# Show graph\nplt.show()", 'cell-4', 'exec'), globals(), globals())

exec(compile("color = ['lightblue', 'blue', 'purple', 'red', 'black']\nedgecolor = ['red', 'orange', 'darkblue', 'darkred', 'yellow']\n\n# Create bars\nfig, ax = plt.subplots()\nax.bar(df['bars'], df['height'],\n       color=color,\n       edgecolor=edgecolor,\n       linewidth=3)\n\n# Show graph\nplt.show()", 'cell-5', 'exec'), globals(), globals())
