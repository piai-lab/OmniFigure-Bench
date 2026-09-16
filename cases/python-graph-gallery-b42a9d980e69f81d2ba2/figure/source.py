# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile("import pandas as pd\n# libraries\nimport seaborn as sns\nimport matplotlib.pyplot as plt\n\nplt.rcParams['figure.dpi'] = 300", 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-tips.gz", compression="gzip")', 'cell-2', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\n\n# Grouped violinplot\nsns.violinplot(x="day", y="total_bill", hue="smoker", data=df, palette="Pastel1")\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('sns.set_theme(style="darkgrid")\n\n# Grouped violinplot\nsns.violinplot(x="smoker", y="total_bill", hue="day", data=df, palette="Pastel1")\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('# Grouped violinplot\nsns.violinplot(x="smoker", y="total_bill", hue="day", data=df, palette="Pastel1", split=True)\nplt.show()', 'cell-5', 'exec'), globals(), globals())
