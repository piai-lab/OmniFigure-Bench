# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nimport pandas as pd\nfrom plottable import Table', 'cell-1', 'exec'), globals(), globals())

exec(compile("data = {'Score': [8, 6, 10, 3, 9],\n        'Value': [50.42, 17.01, 42.90, 6.83, 92.06],\n        'Comment': ['Nice', 'Cool', 'Fun', 'Bad', 'Okay']}\ndf = pd.DataFrame(data)", 'cell-2', 'exec'), globals(), globals())

exec(compile('# Init a figure \n\ndf = pd.read_csv("data/001-python-graph-gallery-4ec9e34bb7baa2c4d556.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df)\n\n# Display the output\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('from plottable import ColumnDefinition\n\n# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Define the things to change\ncolumn_definitions = [ColumnDefinition(name=\'Score\', # name of the column to change\n                                       title=\'Score custom\', # new title for the column\n                                       textprops={"ha": "left", "weight": "bold"}, # properties to apply\n                                      )]\n\n# Create the table object with the column definitions parameter\ntab = Table(df, column_definitions=column_definitions)\n\n# Display the output\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the table object with the column definitions parameter\ntab = Table(df, textprops={"ha": "left", "weight": "bold"}, # text properties\n            row_dividers=False, # remove lines between rows\n            footer_divider=True, # add a reference line at the end\n    )\n\n# Display the output\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the table object with the column definitions parameter\ntab = Table(df)\n\n# Apply modifications to the Score col and the second (idx=1) row\ntab.columns["Score"].set_facecolor(\'lightblue\')\ntab.rows[1].set_fontcolor(\'green\')\n\n# Display the output\nplt.show()', 'cell-6', 'exec'), globals(), globals())
