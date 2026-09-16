# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('# library\nimport seaborn as sns\nimport matplotlib.pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# Create a dataset\ndf = pd.DataFrame(\n    np.random.random((5,5)),\n    columns=["a","b","c","d","e"]\n)', 'cell-1', 'exec'), globals(), globals())

exec(compile('# Default heatmap: just a visualization of this square matrix\n\ndf = pd.read_csv("data/001-python-graph-gallery-926366538b3f9ca4e81e.gz", compression="gzip")\n\nsns.heatmap(df)\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile("# Calculate correlation between each pair of variable\ncorr_matrix=df.corr()\n\n# plot it\nsns.heatmap(corr_matrix, cmap='PuOr')\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile('# Calculate correlation between each pair of variable\ncorr_matrix=df.corr()\n\n# Can be great to plot only a half matrix\n# Generate a mask for the upper triangle\nmask = np.zeros_like(corr_matrix)\nmask[np.triu_indices_from(mask)] = True\n\n# Draw the heatmap with the mask\nsns.heatmap(corr_matrix, mask=mask, square=True)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# Create long format\ndf = pd.DataFrame({\n    \'feature\': list(range(1,6))*5,\n    \'people\': np.repeat(("A","B","C","D","E"),5),\n    \'value\': np.random.random(25)\n})\n\n# Turn long format into a wide format\ndf_wide = df.pivot_table(\n    index=\'people\',\n    columns=\'feature\',\n    values=\'value\'\n)\n\n# plot it\nsns.heatmap(df_wide)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
