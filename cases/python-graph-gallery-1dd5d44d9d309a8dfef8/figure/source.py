# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport geopandas as gpd\nimport matplotlib.pyplot as plt\nfrom pypalettes import load_cmap, load_palette\n\n# load the dataset\ndf = gpd.read_file(\n    "https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/all_world.geojson"\n)\ndf = df[df["name"] != "Antarctica"]\n\ncmap = load_cmap("Coconut")\n\n# display the world map\n\nx = pd.read_csv("data/001-python-graph-gallery-1dd5d44d9d309a8dfef8.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(10, 10), dpi=300)\nax.set_axis_off()\ndf.plot(ax=ax, cmap=cmap, edgecolor="white", linewidth=0.3)\nplt.show()', 'cell-1', 'exec'), globals(), globals())

exec(compile('from pypalettes import load_cmap\n\ncmap = load_cmap("ClaudeMonet")\ncmap', 'cell-2', 'exec'), globals(), globals())

exec(compile('import matplotlib.pyplot as plt\nimport numpy as np\n\ndata = np.random.randn(20, 20)\n\nplt.imshow(data, cmap=cmap)\nplt.colorbar()\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('from pypalettes import load_cmap\n\ncmap = load_cmap("ClaudeMonet", cmap_type="continuous")\ncmap', 'cell-4', 'exec'), globals(), globals())

exec(compile('plt.imshow(data, cmap=cmap)\nplt.colorbar()\nplt.show()', 'cell-5', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo")', 'cell-6', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo", reverse=True)', 'cell-7', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo", keep_first_n=3)', 'cell-8', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo", keep=[True, False, False, True, True])', 'cell-9', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo", repeat=3)', 'cell-10', 'exec'), globals(), globals())

exec(compile('load_cmap("FridaKahlo", shuffle=1)', 'cell-11', 'exec'), globals(), globals())

exec(compile('cmap = load_cmap("Acadia")\npalette = load_palette("Acadia")\n\ncmap', 'cell-12', 'exec'), globals(), globals())

exec(compile('palette', 'cell-13', 'exec'), globals(), globals())

exec(compile('cmap.name', 'cell-14', 'exec'), globals(), globals())

exec(compile('cmap.source', 'cell-15', 'exec'), globals(), globals())

exec(compile('cmap.kind', 'cell-16', 'exec'), globals(), globals())

exec(compile('from pypalettes import create_cmap\n\ncmap = create_cmap(\n    colors=["#D57A6DFF", "#E8B762FF", "#9CCDDFFF", "#525052FF"],\n    cmap_type="continuous",\n)', 'cell-17', 'exec'), globals(), globals())

exec(compile('import matplotlib.pyplot as plt\nimport numpy as np\n\nx = np.linspace(0, 20, 1000)\ny = np.sin(x)\n\nplt.scatter(x, y, c=y, cmap=cmap)\nplt.colorbar()\nplt.show()', 'cell-18', 'exec'), globals(), globals())

exec(compile('load_cmap(["Joyful", "Juarez", "Kandinsky"])', 'cell-19', 'exec'), globals(), globals())

exec(compile('load_cmap()', 'cell-20', 'exec'), globals(), globals())

exec(compile('load_cmap("fridaqallo")', 'cell-21', 'exec'), globals(), globals())
