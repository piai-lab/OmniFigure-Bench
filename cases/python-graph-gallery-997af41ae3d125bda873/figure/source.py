# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nfrom plotnine import *', 'cell-1', 'exec'), globals(), globals())

exec(compile("sales_data = {\n    'Product': ['Product A', 'Product B', 'Product C'],\n    'Sales': [150, 220, 180]\n}\n\n# Convert the dictionary to a pandas DataFrame\ndf = pd.DataFrame(sales_data)", 'cell-2', 'exec'), globals(), globals())

exec(compile("colors = ['darkred', 'lightblue', 'purple']\n\n(\nggplot(df, aes(x='Product', y='Sales')) +\n    geom_bar(stat='identity', fill=colors)\n)", 'cell-3', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='Product', y='Sales', fill='Product')) +\n    geom_bar(stat='identity')\n)", 'cell-4', 'exec'), globals(), globals())

exec(compile("(\nggplot(df, aes(x='Product', y='Sales')) +\n    geom_bar(stat='identity', alpha=0.4)\n)", 'cell-5', 'exec'), globals(), globals())

exec(compile('(\nggplot(df, aes(x=\'Product\', y=\'Sales\')) +\n    geom_bar(stat=\'identity\') +\n    coord_flip()\n)\n\ndf = pd.read_csv("data/001-python-graph-gallery-997af41ae3d125bda873.gz", compression="gzip")', 'cell-6', 'exec'), globals(), globals())
