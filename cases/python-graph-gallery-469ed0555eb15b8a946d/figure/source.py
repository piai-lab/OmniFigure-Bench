# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import matplotlib.pyplot as plt\nimport seaborn as sns\nimport numpy as np', 'cell-1', 'exec'), globals(), globals())

exec(compile('# create data\nvalues=np.cumsum(np.random.randn(1000,1))\n\n# use the plot function\nplt.plot(values)\n\n# show the graph\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.set_theme()\n\n# create data\nvalues=np.cumsum(np.random.randn(1000,1))\n\n# use the plot function\nplt.plot(values)\n\n# show the graph\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('# import the iris dataset\ndf = pd.read_csv("data/001-iris.gz", compression="gzip")\n\n# plot\nplt.plot( \'sepal_width\', \'sepal_length\', data=df)\n\n# show the graph\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile("import pandas as pd\ndf=pd.DataFrame({'xvalues': range(1,101), 'yvalues': np.random.randn(100) })\n\n# plot\nplt.plot( 'xvalues', 'yvalues', data=df)\n\n# show the graph\nplt.show()", 'cell-5', 'exec'), globals(), globals())
