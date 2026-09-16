# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nimport pandas as pd', 'cell-1', 'exec'), globals(), globals())

exec(compile("height = [8, 7, 3, 12, 9]\nbars = ('A', 'B', 'C', 'D', 'E')\n\ndf = pd.DataFrame({'height': height,\n                   'bars': bars})", 'cell-2', 'exec'), globals(), globals())

exec(compile('# Create a figure and axis\n\ndf = pd.read_csv("data/001-python-graph-gallery-9dffe4057561ef46dae9.gz", compression="gzip")\n\nfig, ax = plt.subplots()\n\n# Create bars\nax.bar(df[\'bars\'], df[\'height\'],\n       hatch=\'/\')\n\n# Show the graphic\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("# Create a figure and axis\nfig, ax = plt.subplots()\n\n# Create bars\nbars = ax.bar(df['bars'], df['height'])\n\n# Define some hatches\nhatches = ['-', '/', '||', '*', '+']\nfor bar, hatch in zip(bars, hatches):\n    bar.set_hatch(hatch)\n\n# Show the graphic\nplt.show()", 'cell-4', 'exec'), globals(), globals())
