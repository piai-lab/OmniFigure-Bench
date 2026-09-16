# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport palmerpenguins\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('penguins = palmerpenguins.load_penguins().dropna()\npenguins.head()', 'cell-2', 'exec'), globals(), globals())

exec(compile('COLUMNS = ["bill_length_mm", "bill_depth_mm", "flipper_length_mm", "body_mass_g"]\nCOLORS = ["#386cb0", "#fdb462", "#7fc97f"]\nSPECIES = ["Adelie", "Gentoo", "Chinstrap"]', 'cell-3', 'exec'), globals(), globals())

exec(compile('# A layout of 4x4 subplots\n\npenguins = pd.read_csv("data/001-python-graph-gallery-6de177ac4118086a29c8.gz", compression="gzip")\n\nfig, axes = plt.subplots(4, 4, figsize = (12, 8), sharex="col", tight_layout=True)\n\nfor i in range(len(COLUMNS)):\n    for j in range(len(COLUMNS)):\n        # If this is the lower-triangule, add a scatterlpot for each group.\n        if i > j:\n            for species, color in zip(SPECIES, COLORS):\n                data = penguins[penguins["species"] == species]\n                axes[i, j].scatter(COLUMNS[j], COLUMNS[i], color=color, alpha=0.5, data=data)\n\n        # If this is the main diagonal, add histograms\n        if i == j:\n            for species, color in zip(SPECIES, COLORS):\n                data = penguins[penguins["species"] == species]\n                axes[i, j].hist(COLUMNS[j], bins=15, alpha=0.5, data=data)', 'cell-4', 'exec'), globals(), globals())

exec(compile('for i in range(len(COLUMNS)):\n    for j in range(len(COLUMNS)):\n        # If on the upper triangle\n        if i < j:\n            axes[i, j].remove()\n\n# See the chart now\nfig', 'cell-5', 'exec'), globals(), globals())
