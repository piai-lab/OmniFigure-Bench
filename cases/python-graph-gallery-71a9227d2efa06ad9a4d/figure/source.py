# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt\nimport dayplot as dp', 'cell-1', 'exec'), globals(), globals())

exec(compile('df = dp.load_dataset()\ndf', 'cell-2', 'exec'), globals(), globals())

exec(compile('df = pd.read_csv("data/001-python-graph-gallery-71a9227d2efa06ad9a4d.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    ax=ax,\n)\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    cmap="Reds",  # red-ish colormap\n    ax=ax,\n)\nplt.show()', 'cell-4', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    cmap="Reds",\n    vmin=2,\n    vcenter=3,\n    vmax=10,\n    ax=ax,\n)\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    color_for_none="skyblue",  # light blue color\n    ax=ax,\n)\nplt.show()', 'cell-6', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    edgecolor="black",  # black egdecolor\n    edgewidth=1,  # required to make the edges visible\n    mutation_scale=0.8,  # smaller boxes\n    ax=ax,\n)\nplt.show()', 'cell-7', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    boxstyle="circle",  # circle\n    ax=ax,\n)\nplt.show()', 'cell-8', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    boxstyle="round",  # round\n    ax=ax,\n)\nplt.show()', 'cell-9', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(15, 6), dpi=300)\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    boxstyle="sawtooth",  # sawtooth\n    ax=ax,\n)\nplt.show()', 'cell-10', 'exec'), globals(), globals())

exec(compile('fig, (ax1, ax2) = plt.subplots(nrows=2, figsize=(16, 4), dpi=300)\n\n# 2025 heatmap\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2025-01-01",\n    end_date="2025-12-31",\n    cmap="Blues",\n    ax=ax1,  # top axes\n)\n\n# 2024 heatmap\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    cmap="Blues",\n    ax=ax2,  # bottom axes\n)\n\nplt.show()', 'cell-11', 'exec'), globals(), globals())

exec(compile('fig, (ax1, ax2) = plt.subplots(nrows=2, figsize=(16, 4), dpi=300)\n\n# 2025 heatmap\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2025-01-01",\n    end_date="2025-12-31",\n    cmap="Blues",\n    ax=ax1,  # top axes\n)\n\n# 2024 heatmap\ndp.calendar(\n    dates=df["dates"],\n    values=df["values"],\n    start_date="2024-01-01",\n    end_date="2024-12-31",\n    cmap="Blues",\n    ax=ax2,  # bottom axes\n)\n\n# labels\ntext_args = dict(x=-4, y=3.5, size=30, rotation=90, color="#aaa", va="center")\nax1.text(s="2025", **text_args)\nax2.text(s="2024", **text_args)\n\nplt.show()', 'cell-12', 'exec'), globals(), globals())
