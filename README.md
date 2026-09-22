---
pretty_name: OmniFigureBench
configs:
- config_name: cases
  default: true
  data_files:
  - split: test
    path: data/cases/test-*.parquet
- config_name: t1
  data_files:
  - split: test
    path: data/t1/test-*.parquet
- config_name: t2
  data_files:
  - split: test
    path: data/t2/test-*.parquet
- config_name: t3
  data_files:
  - split: test
    path: data/t3/test-*.parquet
---

# OmniFigureBench

OmniFigureBench is the benchmark dataset for OmniFigure. T1 tests retrieval from anonymous typed data and relation contracts, T2 tests retrieval after a required data relation is removed, and T3 tests figure generation from a visualization prompt and selected data.

For T1, model inputs are the anonymous query bundles and the fixed candidate library under `data/t1`; positive and negative IDs are evaluation-only labels, and every unlabeled candidate remains unknown.

See the [OmniFigure manuscript](https://github.com/Vinnish-A/OmniFigure/blob/main/manuscript.md) for details.
