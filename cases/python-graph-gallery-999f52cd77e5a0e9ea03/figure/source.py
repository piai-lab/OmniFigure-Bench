# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nimport pandas as pd\nfrom plottable import Table', 'cell-1', 'exec'), globals(), globals())

exec(compile("data = {'Score': [80, 60, 20, 30, 90],\n        'Value': [50.42, 17.01, 42.90, 6.83, 92.06],\n        'Comment': ['Nice', 'Cool', 'Fun', 'Bad', 'Okay']}\ndf = pd.DataFrame(data)", 'cell-2', 'exec'), globals(), globals())

exec(compile('# Init a figure \n\ndf = pd.read_csv("data/001-python-graph-gallery-999f52cd77e5a0e9ea03.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df)\n\n# Change the color\ntab.columns[\'Value\'].set_facecolor("lightblue")\ntab.columns[\'Score\'].set_fontcolor("green")\n\n# Display the output\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df)\n\n# Change the color\nfor col in df.columns:\n    tab.columns[col].set_facecolor("lightblue")\n    tab.columns[col].set_fontcolor("red")\n\n# Display the output\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df)\n\n# Change the color\ntab.rows[1].set_facecolor("lightblue")\ntab.rows[2].set_fontcolor("red")\n\n# Display the output\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile("# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df,\n            even_row_color='lightgrey',\n            odd_row_color='orange')\n\n# Display the output\nplt.show()", 'cell-6', 'exec'), globals(), globals())

exec(compile('from matplotlib.cm import Blues\nfrom plottable import ColumnDefinition\n\n# Init a figure \nfig, ax = plt.subplots(figsize=(5, 5))\n\n# Create the Table() object\ntab = Table(df,\n            column_definitions=[ColumnDefinition(name="Score", cmap=Blues)])\n\n# Display the output\nplt.show()', 'cell-7', 'exec'), globals(), globals())
