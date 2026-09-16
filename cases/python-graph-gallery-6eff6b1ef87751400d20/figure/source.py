# Standard inputs materialized by OmniFigure Corpus 1.13.0.
exec(compile('import pandas as pd\n# Libraries\nimport matplotlib.pyplot as plt\nimport numpy as np\nfrom scipy import stats\n\nx = np.arange(1990, 2020) # (N,) array-like\n\ny = [np.random.randint(0, 5, size=30) for _ in range(5)] # (M, N) array-like\n\n\ngrid = pd.read_csv("data/001-python-graph-gallery-6eff6b1ef87751400d20.gz", compression="gzip")\n\nfig, ax = plt.subplots(figsize=(10, 7))\nax.stackplot(x, y);', 'cell-1', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 7))\nax.stackplot(x, y, baseline="sym")\nax.axhline(0, color="black", ls="--");', 'cell-2', 'exec'), globals(), globals())

exec(compile('grid = np.linspace(-3, 3, num=100)\nplt.plot(grid, stats.norm.pdf(grid));', 'cell-3', 'exec'), globals(), globals())

exec(compile('def gaussian_smooth(x, y, sd):\n    weights = np.array([stats.norm.pdf(x, m, sd) for m in x])\n    weights = weights / weights.sum(1)\n    return (weights * y).sum(1)', 'cell-4', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 7))\ny_smoothed = [gaussian_smooth(x, y_, 1) for y_ in y]\nax.stackplot(x, y_smoothed, baseline="sym");', 'cell-5', 'exec'), globals(), globals())

exec(compile('def gaussian_smooth(x, y, grid, sd):\n    weights = np.transpose([stats.norm.pdf(grid, m, sd) for m in x])\n    weights = weights / weights.sum(0)\n    return (weights * y).sum(1)', 'cell-6', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(figsize=(10, 7))\ngrid = np.linspace(1985, 2025, num=500)\ny_smoothed = [gaussian_smooth(x, y_, grid, 1) for y_ in y]\nax.stackplot(grid, y_smoothed, baseline="sym");', 'cell-7', 'exec'), globals(), globals())

exec(compile('fig, ax = plt.subplots(1, 2, figsize=(12, 6))\n# sd of 0.6\ny_smoothed_1 = [gaussian_smooth(x, y_, grid, 0.6) for y_ in y]\n# sd of 1.5\ny_smoothed_2 = [gaussian_smooth(x, y_, grid, 1.5) for y_ in y]\n\nax[0].stackplot(grid, y_smoothed_1, baseline="sym")\nax[1].stackplot(grid, y_smoothed_2, baseline="sym");', 'cell-8', 'exec'), globals(), globals())

exec(compile('COLORS = ["#D0D1E6", "#A6BDDB", "#74A9CF", "#2B8CBE", "#045A8D"]\nfig, ax = plt.subplots(figsize=(10, 7))\n# Colors in the `COLORS` list are assigned to individual areas from bottom to top.\nax.stackplot(grid, y_smoothed, colors=COLORS, baseline="sym");', 'cell-9', 'exec'), globals(), globals())
