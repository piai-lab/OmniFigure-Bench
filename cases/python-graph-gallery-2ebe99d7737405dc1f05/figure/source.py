# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile('data = {\n    "Product": ["Product A", "Product A", "Product A", "Product B", "Product B", "Product B"],\n    "Segment": ["Segment 1", "Segment 2", "Segment 3", "Segment 1", "Segment 2", "Segment 3"],\n    "Amount_sold": [100, 120, 120, 80, 160, 150]\n}\n\ndf = pd.DataFrame(data)', 'cell-2', 'exec'), globals(), globals())

exec(compile('# Pivot the data to have \'Product\' as columns and \'Segment\' as the index\npivot_df = df.pivot(index=\'Segment\',\n                    columns=\'Product\',\n                    values=\'Amount_sold\')\n\n# Create a grouped barplot\npivot_df.plot.bar(grid=True)\n\n\ndf = pd.read_csv("data/001-python-graph-gallery-2ebe99d7737405dc1f05.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("# Pivot the data to have 'Product' as columns and 'Segment' as the index\npivot_df = df.pivot(index='Segment',\n                    columns='Product',\n                    values='Amount_sold')\n\n# Create a grouped barplot\ncolors = ['purple', 'orange']\nax = pivot_df.plot.barh(grid=True,\n                       color=colors,\n                       figsize=(6,6))\n\n# Add legend\nplt.legend(loc='lower right')\n\n#Add title and label\nax.set_xlabel('Segment')\nax.set_ylabel('Amount Sold')\nax.set_title('Sales by Segment and Product')\n\nplt.show()", 'cell-4', 'exec'), globals(), globals())
