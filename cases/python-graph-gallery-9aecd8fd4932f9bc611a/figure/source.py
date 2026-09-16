# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# Libraries\nimport seaborn as sns\nimport matplotlib.pyplot as plt\nimport numpy as np\n\n\nmy_variable = pd.read_csv("data/001-python-graph-gallery-9aecd8fd4932f9bc611a.gz", compression="gzip")\n\nplt.rcParams["figure.dpi"] = 300', 'cell-1', 'exec'), globals(), globals())

exec(compile('my_variable = np.random.normal(loc=10, scale=5, size=1000)', 'cell-2', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10))\n\nsns.swarmplot(y=my_variable, ax=ax)\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10))\n\nsns.swarmplot(\n    x=my_variable,\n    ax=ax,\n    color="red",  # Point color\n    edgecolor="black",  # Edge color\n    linewidth=0.9,  # Edge size\n)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('sample_size = 500  # Define the size of the random data samples.\n\ndata_group1 = np.random.normal(\n    loc=2, scale=2, size=sample_size\n)  # Generate data points for \'Group 1\'\ndata_group2 = np.random.normal(\n    loc=5, scale=2, size=sample_size\n)  # Generate data points for \'Group 2\'\ndata_combined = np.concatenate(\n    [data_group1, data_group2]\n)  # Concatenate the data to create a combined dataset\n\ncategory_feature = ["Group 1"] * sample_size + [\n    "Group 2"\n] * sample_size  # List that indicates the category for each data point', 'cell-5', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 10))\n\nsns.swarmplot(\n    x=category_feature,  # Group labels\n    ax=ax,\n    y=data_combined,  # Numeric variable\n    palette="Set2",  # Color set used\n    hue=category_feature,  # Add a legend\n)\n\nplt.xlabel("Category")\nplt.ylabel("Data")\nplt.show()', 'cell-6', 'exec'), globals(), globals())

exec(compile('from pypalettes import load_palette\n\nfig, ax = plt.subplots(figsize=(10, 10))\n\n# load a palette\npalette = load_palette("classic")\n\nsns.swarmplot(\n    x=category_feature,  # Group labels\n    ax=ax,\n    y=data_combined,  # Numeric variable\n    palette=palette,  # Color set used\n    hue=category_feature,  # Add a legend\n    size=7,\n)\n\nplt.xlabel("Category")\nplt.ylabel("Data")\nplt.show()', 'cell-7', 'exec'), globals(), globals())
