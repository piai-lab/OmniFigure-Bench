# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('data = pd.read_csv("data/001-python-graph-gallery-c2add0a0a703188474c8.gz", compression="gzip")\n\nplt.get_cmap(\'Purples\')', 'cell-2', 'exec'), globals(), globals())

exec(compile("plt.get_cmap('Spectral')", 'cell-3', 'exec'), globals(), globals())

exec(compile('# Load libraries\nimport matplotlib.pyplot as plt\nimport pandas as pd\nimport numpy as np\nimport random\n\n# Fix random seed for reproducibility\nnp.random.seed(1)', 'cell-4', 'exec'), globals(), globals())

exec(compile("# Create some data\nsize = 30\ndata = pd.DataFrame({\n   'x': np.random.randn(size),\n   'y': np.random.randn(size),\n   'z': np.random.randn(size)\n})\ndata.head()", 'cell-5', 'exec'), globals(), globals())

exec(compile("# Iniate a figure for the scatter plot\nfig, axs = plt.subplots(ncols=2, dpi=300, figsize=(10, 5))\n\n# Define our colormaps\ncmap1 = plt.get_cmap('Purples')\ncmap2 = plt.get_cmap('Spectral')\n\n# Left chart\naxs[0].scatter(data['x'], data['y'], c=data['z'], s=300, cmap=cmap1)\naxs[0].set_title('Purples colormap')\n\n# Right chart\naxs[1].scatter(data['x'], data['y'], c=data['z'], s=300, cmap=cmap2)\naxs[1].set_title('Spectral colormap')\n\n# Display the plot\nplt.show()", 'cell-6', 'exec'), globals(), globals())
