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
---

# OmniFigureBench

OmniFigureBench is the benchmark dataset for OmniFigure. It contains two tasks: T1 tests retrieval under representation changes, and T2 tests retrieval after a required data relation is removed.

See the [OmniFigure manuscript](https://github.com/Vinnish-A/OmniFigure/blob/main/manuscript.md) for details.
