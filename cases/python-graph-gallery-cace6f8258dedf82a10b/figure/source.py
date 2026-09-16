# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nfrom mpl_toolkits.axes_grid1.inset_locator import inset_axes\n\nimport pandas as pd', 'cell-1', 'exec'), globals(), globals())

exec(compile("x = ['Group A', 'Group B', 'Group C', 'Group D']\ny = [38, 47, 25, 30]\n\ndf = pd.DataFrame(\n    {'x': x,\n     'y': y}\n)", 'cell-2', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-cace6f8258dedf82a10b.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(8, 6))\nax.bar(df[\'x\'], df[\'y\'])\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(8, 8))\nax.bar(df[\'x\'], df[\'y\'])\n\nsub_ax = inset_axes(\n    parent_axes=ax,\n    width="40%",\n    height="30%",\n    borderpad=1  # padding between parent and inset axes\n)\n\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(8, 8))\n\n# main plot\nax.bar(df[\'x\'], df[\'y\'])\n\n# create inset plot\nsub_ax = inset_axes(\n    parent_axes=ax,\n    width="40%",\n    height="30%",\n    borderpad=1  # padding between parent and inset axes\n)\n\n# add content inside inset plot\nrandom_variable = [1, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5]\nsub_ax.hist(\n    random_variable,\n    bins=5,\n    color=\'red\',\n    alpha=0.5\n)\n\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile("fig, ax = plt.subplots(figsize=(8, 8))\n\n# main plot\nax.bar(df['x'], df['y'], color='#d5e9f5')\n\n# create inset plot\nsub_ax = inset_axes(\n    parent_axes=ax,\n    width=3.5,\n    height=1.5,\n    loc='center',\n    axes_kwargs={\n        'facecolor': '#beface'\n    }\n)\n\n# add content inside inset plot\nrandom_variable = [1, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5]\nsub_ax.hist(\n    random_variable,\n    bins=5,\n    color='red',\n    alpha=0.5\n)\nsub_ax.set_title('Histogram of Random Variable')\n\nplt.show()", 'cell-6', 'exec'), globals(), globals())
