# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt', 'cell-1', 'exec'), globals(), globals())

exec(compile("# Create a list with 3 different categories\ncategory = ['Group1']*30 + ['Group2']*50 + ['Group3']*20\n\n# Store the data into a dataframe\ndf = pd.DataFrame({'category': category})", 'cell-2', 'exec'), globals(), globals())

exec(compile('# Get the repartition of each category\nvalues = df[\'category\'].value_counts()\n\n# Create the plot\nvalues.plot.bar(grid=True) # Add a grid in the background\n\ndf = pd.read_csv("data/001-python-graph-gallery-f220be15b0959b68656b.gz", compression="gzip")\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile("# Get the repartition of each category\nvalues = df['category'].value_counts()\n\n# Define the desired order of categories\ndesired_order = ['Group1', 'Group2', 'Group3']  # Change this order as needed\nvalues = values.reindex(desired_order) # Reindex the values in the desired order\n\n# Create the plot\nvalues.plot.bar(grid=True) # Add a grid in the background\nplt.show()", 'cell-4', 'exec'), globals(), globals())

exec(compile("# Get the repartition of each category\nvalues = df['category'].value_counts()\n\n# Create the plot as a horizontal bar plot\nvalues.plot.barh(grid=True)  # Use barh for a horizontal bar plot\nplt.show()", 'cell-5', 'exec'), globals(), globals())

exec(compile("# Get the repartition of each category\nvalues = df['category'].value_counts()\n\n# Define colors to use\ncolors = ['#69b3a2', '#cb1dd1', 'palegreen']\n\n# Create the plot as a horizontal bar plot\nvalues.plot.bar(color=colors,\n                grid=True)  # Use barh for a horizontal bar plot\nplt.show()", 'cell-6', 'exec'), globals(), globals())

exec(compile("# Get the repartition of each category\nvalues = df['category'].value_counts()\n\n# Define the desired order of categories\ndesired_order = ['Group1', 'Group2', 'Group3']  # Change this order as needed\nvalues = values.reindex(desired_order) # Reindex the values in the desired order\n\n# Define colors to use\ncolors = ['#69b3a2', '#cb1dd1', 'palegreen']\n\n# Create the plot as a horizontal bar plot\nax = values.plot.barh(color=colors,\n                grid=True, \n                )  \n\n# Add title and label\nax.set_title('Customized Barplot')\nax.set_xlabel('Numbers by category')\n\nplt.legend()\nplt.show()", 'cell-7', 'exec'), globals(), globals())
