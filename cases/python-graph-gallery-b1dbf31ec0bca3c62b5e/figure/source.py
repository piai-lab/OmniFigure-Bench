# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile("# libraries\nimport pandas as pd\nimport matplotlib.pyplot as plt\nimport numpy as np\n\n# create data\ndf = pd.DataFrame({\n   'x': np.random.normal(size=100000),\n   'y': np.random.normal(size=100000)\n})\ndf.head()", 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-b1dbf31ec0bca3c62b5e.gz", compression="gzip")\n\nfig, axs = plt.subplots(ncols=2, figsize=(8,4))\n\n# Make the plot\naxs[0].hexbin(df[\'x\'], df[\'y\'], gridsize=(15,15))\n\n# We can control the size of the bins:\naxs[1].hexbin(df[\'x\'], df[\'y\'], gridsize=(150,150))\n\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile("fig, axs = plt.subplots(ncols=2, nrows=2, figsize=(8,8))\n\n# red colormap\naxs[0,0].hexbin(df['x'], df['y'], gridsize=(15,15), cmap=plt.cm.Reds_r)\naxs[0,0].set_title('cmap=plt.cm.Reds')\n\n# blue colormap\naxs[0,1].hexbin(df['x'], df['y'], gridsize=(15,15), cmap=plt.cm.Blues_r)\naxs[0,1].set_title('cmap=plt.cm.Blues')\n\n# green colormap\naxs[1,0].hexbin(df['x'], df['y'], gridsize=(15,15), cmap=plt.cm.Greens_r)\naxs[1,0].set_title('cmap=plt.cm.Greens')\n\n# grey colormap\naxs[1,1].hexbin(df['x'], df['y'], gridsize=(15,15), cmap=plt.cm.Greys_r)\naxs[1,1].set_title('cmap=plt.cm.Greys')\n\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile("plt.hexbin(df['x'], df['y'], gridsize=(15,15), cmap=plt.cm.Greys_r)\nplt.colorbar()\nplt.show()", 'cell-4', 'exec'), globals(), globals())
