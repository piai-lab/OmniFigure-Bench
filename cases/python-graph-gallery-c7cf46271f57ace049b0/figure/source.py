# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt\n\ndf = pd.DataFrame(\n    {\n        "x": range(1, 6),\n        "y1": [10, 4, 6, 5, 3],\n        "y2": [12, 2, 7, 10, 1],\n        "y3": [8, 18, 5, 7, 6],\n    }\n)\ndf.head()', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-c7cf46271f57ace049b0.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(10, 10), dpi=300)\n\nax.stackplot(\n    df["x"],\n    df["y1"],\n    df["y2"],\n    df["y3"],\n    colors=["#00496FFF", "#0F85A0FF", "#EDD746FF"],\n)\n\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10), dpi=300)\n\nax.stackplot(\n    df["x"],\n    df["y1"],\n    df["y2"],\n    df["y3"],\n    edgecolor="black",\n    linewidth=3,\n    colors=["#00496FFF", "#0F85A0FF", "#EDD746FF"],\n)\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10), dpi=300)\n\nax.stackplot(\n    df["x"],\n    df["y1"],\n    df["y2"],\n    df["y3"],\n    edgecolor="black",\n    linewidth=3,\n    alpha=0.6,\n    colors=["#00496FFF", "#0F85A0FF", "#EDD746FF"],\n)\n\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10), dpi=300)\n\nax.stackplot(\n    df["x"],\n    df["y1"],\n    df["y2"],\n    df["y3"],\n    edgecolor="black",\n    linewidth=3,\n    colors=["#00496FFF", "#0F85A0FF", "#EDD746FF"],\n    hatch=["*", ".", "+"],\n)\n\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('from pypalettes import load_palette\n\ncolors = load_palette("Acadia")\n\nfig, ax = plt.subplots(figsize=(10, 10), dpi=300)\n\nax.stackplot(\n    df["x"], df["y1"], df["y2"], df["y3"], edgecolor="black", linewidth=2, colors=colors\n)\n\nplt.show()', 'cell-6', 'exec'), globals(), globals())
