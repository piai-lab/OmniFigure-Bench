# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('# library\nimport seaborn as sns\nimport matplotlib.pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# Create a dataset\ndf = pd.DataFrame(\n    np.random.random((5, 5)),\n    columns=["a", "b", "c", "d", "e"]\n)', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-f03ddd0fe12c8f5ba31f.gz", compression="gzip")\n\nfig, axs = plt.subplots(\n    nrows=3, ncols=3,\n    figsize=(12, 10)\n)\n\n# plot using a color palette\nsns.heatmap(df, cmap="YlGnBu", ax=axs[0, 0])\nsns.heatmap(df, cmap="Blues", ax=axs[0, 1])\nsns.heatmap(df, cmap="coolwarm", ax=axs[0, 2])\nsns.heatmap(df, cmap="BuPu", ax=axs[1, 0])\nsns.heatmap(df, cmap="Greens", ax=axs[1, 1])\nsns.heatmap(df, cmap="Oranges", ax=axs[1, 2])\nsns.heatmap(df, cmap="Reds", ax=axs[2, 0])\nsns.heatmap(df, cmap="Purples", ax=axs[2, 1])\nsns.heatmap(df, cmap="YlOrBr", ax=axs[2, 2])\n\nfig.savefig(\n    \'../../static/graph/92-control-color-in-seaborn-heatmaps.png\', dpi=300\n)\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile("fig, axs = plt.subplots(\n    nrows=1, ncols=3,\n    figsize=(12, 3)\n)\n\nsns.heatmap(df, vmin=0, vmax=1, ax=axs[0])\naxs[0].set_title('Default heatmap with range 0 to 1')\n\nsns.heatmap(df, vmin=0.5, vmax=1, ax=axs[1])\naxs[1].set_title('Dark heatmap with range 0.5 to 1')\n\nsns.heatmap(df, vmin=0, vmax=0.5, ax=axs[2])\naxs[2].set_title('Light heatmap with range 0 to 0.5')\n\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile('# create dataset\ndf = np.random.randn(30, 30)\n\n# plot heatmap\nsns.heatmap(df, cmap="PiYG")\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# create dataset\ndf = np.random.randn(30, 30)\n\n# plot heatmap\nsns.heatmap(df, center=1)\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('# create data\ndf = pd.DataFrame(np.random.randn(6, 6))\n\n# make the values in dataset discrete\n# the values will be cut into 3 discrete values: 0,1,2\ndf_q = pd.DataFrame()\nfor col in df:\n    df_q[col] = pd.to_numeric(pd.qcut(df[col], 3, labels=list(range(3))))\n\n# plot it\nsns.heatmap(df_q)\nplt.show()', 'cell-6', 'exec'), globals(), globals())
