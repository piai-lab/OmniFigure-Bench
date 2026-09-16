# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\n\ndf = pd.read_csv("data/001-python-graph-gallery-36943668bbf3f65739cd.gz", compression="gzip")\n\nplt.style.available', 'cell-1', 'exec'), globals(), globals())

exec(compile("# Create a dataset:\nimport numpy as np\nimport pandas as pd\ndf=pd.DataFrame({'x': range(1,101), 'y': np.random.randn(100)*15+range(1,101) })\n\n# plot\nplt.plot( 'x', 'y', data=df, linestyle='none', marker='o')\nplt.show()", 'cell-2', 'exec'), globals(), globals())

exec(compile("plt.style.use('fivethirtyeight')\nplt.plot( 'x', 'y', data=df, linestyle='none', marker='o')\nplt.title('Scatterplot with the five38 theme', fontsize=12)\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile("# create dataset\nheight = [3, 12, 5, 18, 45]\nbars = ('A', 'B', 'C', 'D', 'E')\ny_pos = np.arange(len(bars))\n\n# Create horizontal bars\nplt.barh(y_pos, height)\n\n# Create names on the x-axis\nplt.yticks(y_pos, bars)\n\n# Show graphic\nplt.style.use('dark_background')\nplt.show()", 'cell-4', 'exec'), globals(), globals())
