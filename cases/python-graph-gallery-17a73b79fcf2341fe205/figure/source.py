# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import plotly.express as px\nimport plotly.graph_objects as go\n\n# we will use pandas to read the data\nimport pandas as pd\n\n# create a dataset for the treemaps\ndf = pd.DataFrame({\n    "names": ["Company", "Sales", "Marketing", "Tech", "North Region", "South Region", "SEO", "Advertising", "Development", "Support"],\n    "parents": ["", "Company", "Company", "Company", "Sales", "Sales", "Marketing", "Marketing", "Tech", "Tech"]\n})\ndf.head()', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-17a73b79fcf2341fe205.gz", compression="gzip")\n\nfig = px.treemap(\n    df,\n    names=\'names\',\n    parents=\'parents\'\n)\nfig.update_traces()\nfig.update_layout(margin=dict(t=50, l=25, r=25, b=25))\nfig.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('# save widget to html\nfig.write_html(\n    "../../static/interactiveCharts/580-simple-interactive-treemap-plotly-1.html"\n)', 'cell-3', 'exec'), globals(), globals())

exec(compile("fig = go.Figure(go.Treemap(\n    labels=df['names'],\n    parents=df['parents']\n))\nfig.update_layout(margin=dict(t=50, l=25, r=25, b=25))\nfig.show()", 'cell-4', 'exec'), globals(), globals())

exec(compile('# save widget to html\nfig.write_html(\n    "../../static/interactiveCharts/580-simple-interactive-treemap-plotly-2.html"\n)', 'cell-5', 'exec'), globals(), globals())
