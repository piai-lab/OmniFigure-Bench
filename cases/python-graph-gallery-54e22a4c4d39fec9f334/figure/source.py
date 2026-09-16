# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('# Libraries\nimport matplotlib.pyplot as plt\nimport numpy as np\nimport pandas as pd\n\n# Set figure default figure size\n\nx = pd.read_csv("data/001-python-graph-gallery-54e22a4c4d39fec9f334.gz", compression="gzip")\n\nplt.rcParams["figure.figsize"] = (10, 6)\n# Create a random number generator for reproducibility\nrng = np.random.default_rng(1111)\n\n# Get some random points!\nx = np.array(range(10))\ny = rng.integers(10, 100, 10)\nz = y + rng.integers(5, 20, 10)', 'cell-1', 'exec'), globals(), globals())

exec(compile('plt.plot(x, z, linestyle="-", marker="o", label="Income")\nplt.plot(x, y, linestyle="-", marker="o", label="Expenses")\nplt.legend()\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('plt.plot(\n    x, z, ls="--", lw=3, \n    marker="X", markersize=10, markerfacecolor="red", markeredgecolor="black",\n    label="Income"\n)\nplt.plot(\n    x, y, ls=":", \n    marker="o", markersize=15, markerfacecolor="None", \n    label="Expenses"\n)\nplt.legend()\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('plt.scatter(x, z, label="Income")\nplt.plot(x, z, ls="--")\n\nplt.scatter(x, y, label="Expenses")\nplt.plot(x, y, ls="--")\n\nplt.legend()\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('plt.plot(x, z)\nplt.scatter(x, z, color=["red", "black"] * 5, s=80, zorder=10)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
