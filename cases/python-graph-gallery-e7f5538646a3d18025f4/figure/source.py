# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport palmerpenguins\nimport matplotlib.pyplot as plt\nfrom matplotlib.patches import Patch\nimport numpy as np', 'cell-1', 'exec'), globals(), globals())

exec(compile('penguins = palmerpenguins.load_penguins().dropna()', 'cell-2', 'exec'), globals(), globals())

exec(compile('FLIPPER_LENGTH = penguins["flipper_length_mm"].values\nBILL_LENGTH = penguins["bill_length_mm"].values\n\nSPECIES = penguins["species"].values\nSPECIES_ = np.unique(SPECIES)\n\nCOLORS = ["#1B9E77", "#D95F02", "#7570B3"]', 'cell-3', 'exec'), globals(), globals())

exec(compile('penguins = pd.read_csv("data/001-python-graph-gallery-e7f5538646a3d18025f4.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(8, 6))\nfor species, color in zip(SPECIES_, COLORS):\n    idxs = np.where(SPECIES == species)\n    ax.scatter(\n        FLIPPER_LENGTH[idxs], BILL_LENGTH[idxs], label=species,\n        s=50, color=color, alpha=0.7\n    )\nlegend = ax.legend()\n\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('def scatterplot():\n    fig, ax = plt.subplots(figsize=(8, 6))\n    for species, color in zip(SPECIES_, COLORS):\n        idxs = np.where(SPECIES == species)\n        ax.scatter(\n            FLIPPER_LENGTH[idxs], BILL_LENGTH[idxs],\n            s=50, color=color, alpha=0.7\n        )\n    return fig, ax', 'cell-5', 'exec'), globals(), globals())

exec(compile('fig, ax = scatterplot()\n\nhandles = [\n    Patch(facecolor=color, label=label) \n    for label, color in zip(SPECIES_, COLORS)\n]\n\nax.legend(handles=handles)\n\nplt.show()', 'cell-6', 'exec'), globals(), globals())

exec(compile('fig, ax = scatterplot()\n\nhandles = [\n    Patch(edgecolor=color, label=label, fill=False) \n    for label, color in zip(SPECIES_, COLORS)\n]\n\nax.legend(handles=handles);', 'cell-7', 'exec'), globals(), globals())

exec(compile('fig, ax = scatterplot()\n\nhandles = [\n    Patch(facecolor=color, edgecolor="k", label=label) \n    for label, color in zip(SPECIES_, COLORS)\n]\n\nax.legend(handles=handles)\n\nplt.show()', 'cell-8', 'exec'), globals(), globals())

exec(compile('fig, ax = scatterplot()\n\nhandles = [\n    Patch(facecolor=color, edgecolor="k", label=label, alpha=0.7) \n    for label, color in zip(SPECIES_, COLORS)\n]\n\nlegend = ax.legend(handles=handles, handlelength=1.4, handleheight=1.4)\n\nplt.show()', 'cell-9', 'exec'), globals(), globals())
