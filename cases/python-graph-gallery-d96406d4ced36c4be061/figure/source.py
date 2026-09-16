# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('# libraries\nimport seaborn as sns\nimport matplotlib.pyplot as plt\nimport pandas as pd\nimport numpy as np\n\ndf = pd.DataFrame(\n    np.random.random((10,10)),\n    columns=["a","b","c","d","e","f","g","h","i","j"]\n)', 'cell-1', 'exec'), globals(), globals())

exec(compile('# plot a heatmap with annotation\n\ndf = pd.read_csv("data/001-python-graph-gallery-d96406d4ced36c4be061.gz", compression="gzip")\n\nsns.heatmap(df, annot=True, annot_kws={"size": 7})\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile("# plot a heatmap with custom grid lines\nsns.heatmap(df, linewidths=2, linecolor='yellow')\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile('# plot a heatmap\nsns.heatmap(df, yticklabels=False)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# plot a heatmap\nsns.heatmap(df, cbar=False) \nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('# plot a heatmap\nsns.heatmap(df, xticklabels=4)\nplt.show()', 'cell-6', 'exec'), globals(), globals())
