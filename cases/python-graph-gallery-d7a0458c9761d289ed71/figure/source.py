# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\nimport matplotlib.pyplot as plt\n\nimport geopandas as gpd\nimport cartopy.crs as ccrs\n\n# set a higher resolution\n\ndf = pd.read_csv("data/001-python-graph-gallery-d7a0458c9761d289ed71.gz", compression="gzip")\n\nplt.rcParams[\'figure.dpi\'] = 300\n\n# load the world dataset\nurl = "https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/all_world.geojson"\nworld = gpd.read_file(url)\nworld.head()', 'cell-1', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(12, 8))\n\nax.set_axis_off() # remove border around the axes\nworld.plot(ax=ax)\n\nplt.show()', 'cell-2', 'exec'), globals(), globals())

exec(compile('projection = ccrs.Mercator()\nworld_merc = world.to_crs(projection.proj4_init)\n\nfig, ax = plt.subplots(figsize=(12, 8), subplot_kw={"projection": projection})\n\nax.set_axis_off() # remove border around the axes\nworld_merc.plot(ax=ax)\n\nplt.show()', 'cell-3', 'exec'), globals(), globals())

exec(compile('#Load data\nurl = "https://raw.githubusercontent.com/holtzy/The-Python-Graph-Gallery/master/static/data/earthquakes.csv"\ndf = pd.read_csv(url)\ndf = df[df[\'Depth (km)\']>=0.01] # depth of at least 10 meters\ndf.sort_values(by=\'Depth (km)\', ascending=False, inplace=True)\ndf.head()', 'cell-4', 'exec'), globals(), globals())

exec(compile("fig, ax = plt.subplots(figsize=(12, 8))\n\nax.set_axis_off()\nworld.plot(ax=ax)\nax.scatter(\n   x=df['Longitude'], y=df['Latitude'], s=df['Depth (km)']/3,\n   color='darkred', alpha=0.3\n)\n\nplt.show()", 'cell-5', 'exec'), globals(), globals())

exec(compile("projection = ccrs.Mercator()\nprevious_proj = ccrs.PlateCarree()\nnew_coords = projection.transform_points(previous_proj, df['Longitude'].values, df['Latitude'].values)\nworld_merc = world.to_crs(projection.proj4_init)\n\nfig, ax = plt.subplots(figsize=(12, 8), dpi=300, subplot_kw={'projection':projection})\n\nax.set_axis_off()\nworld_merc.plot(ax=ax)\n\n# transform the coordinates to the projection's CRS\nax.scatter(\n   x=new_coords[:, 0], y=new_coords[:, 1], s=df['Depth (km)']/3,\n   color='darkred', alpha=0.3\n)\n\nplt.show()", 'cell-6', 'exec'), globals(), globals())
