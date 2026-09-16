# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nfrom plotnine import *', 'cell-1', 'exec'), globals(), globals())

exec(compile("sales_data = {\n    'Product': ['Product A', 'Product B', 'Product C'],\n    'Sales': [150, 220, 180]\n}\n\n# Convert the dictionary to a pandas DataFrame\ndf = pd.DataFrame(sales_data)", 'cell-2', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='Product', y='Sales')) +\n    geom_bar(stat='identity')\n)", 'cell-3', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='Product', y='Sales')) +\n    geom_bar(stat='identity', fill='lightblue', color='red')\n)", 'cell-4', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='Product', y='Sales')) +\n    geom_bar(stat='identity', width=0.5)\n)", 'cell-5', 'exec'), globals(), globals())

exec(compile('# Order dataframe according to `Sales`\ndf = df.sort_values(\n    by=\'Sales\',\n    ascending=False # sort in descending order\n)\n\n# Then, set the order of the categories in the \'Product\' column\ndf[\'Product\'] = pd.Categorical(df[\'Product\'], categories=df[\'Product\'])\n\n# Now, you can plot the ordered bar chart\n(\nggplot(df, aes(x=\'Product\', y=\'Sales\')) +\n    geom_bar(stat=\'identity\')\n)\n\ndf = pd.read_csv("data/001-python-graph-gallery-68f737b001626d82deb2.gz", compression="gzip")', 'cell-6', 'exec'), globals(), globals())
