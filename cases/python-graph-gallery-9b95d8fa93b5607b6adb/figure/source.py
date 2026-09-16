# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('# libraries\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({\'x_pos\': range(1,101), \'y_pos\': np.random.randn(100)*15+range(1,101)})\n\n# plot\n\ndf = pd.read_csv("data/001-python-graph-gallery-9b95d8fa93b5607b6adb.gz", compression="gzip")\n\nplt.plot( \'x_pos\', \'y_pos\', data=df, marker=\'o\', color=\'mediumvioletred\')\n\n# show the graph\nplt.show()', 'cell-1', 'exec'), globals(), globals())

exec(compile("# libraries\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({'x_pos': range(1,101), 'y_pos': np.random.randn(100)*15+range(1,101)})\n\n# Plot\nplt.plot( 'x_pos', 'y_pos', data=df, marker='o', color='c')\n\n# Show the graph\nplt.show()", 'cell-2', 'exec'), globals(), globals())

exec(compile("# library\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({'x_pos': range(1,101), 'y_pos': np.random.randn(100)*15+range(1,101)})\n\n# plot\nplt.plot( 'x_pos', 'y_pos', data=df, marker='o', color='#8f9805')\n\n# show the graph\nplt.show()", 'cell-3', 'exec'), globals(), globals())

exec(compile("# libraries\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({'x_pos': range(1,101), 'y_pos': np.random.randn(100)*15+range(1,101)})\n\n# plot\nplt.plot( 'x_pos', 'y_pos', data=df, marker='o', color=(0.9, 0.2, 0.5, 0.2))\n\n# show the graph\nplt.show()", 'cell-4', 'exec'), globals(), globals())

exec(compile("# libraries\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({'x_pos': range(1,101), 'y_pos': np.random.randn(100)*15+range(1,101)})\n\n# plot\nplt.plot( 'x_pos', 'y_pos', data=df, marker='o', color='0.9')\n\n# show the graph\nplt.show()", 'cell-5', 'exec'), globals(), globals())

exec(compile("# libraries\nfrom matplotlib import pyplot as plt\nimport pandas as pd\nimport numpy as np\n\n# dataset\ndf=pd.DataFrame({'x_pos': range(1,101), 'y_pos': np.random.randn(100)*15+range(1,101)})\n\n# plot\nplt.plot( 'x_pos', 'y_pos', data=df, marker='o', color='blue', alpha=0.3)\n\n# show the graph\nplt.show()", 'cell-6', 'exec'), globals(), globals())
