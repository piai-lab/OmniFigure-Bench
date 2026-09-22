"""Check the dataset tables and referenced files."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
from tempfile import TemporaryDirectory

from datasets import Image, load_dataset


def check(root):
    cache = TemporaryDirectory(prefix='omnifigure-bench-')
    tables = {
        name: load_dataset(str(root), name, split='test', cache_dir=cache.name)
        for name in ('cases', 't1', 't2', 't3')
    }
    cases = tables['cases'].cast_column('image', Image(decode=False))
    ids = set(cases['id'])
    assert len(ids) == len(cases) == 1010
    assert len(tables['t1']) == 272
    assert len(tables['t2']) == 506
    assert len(tables['t3']) == 1010
    paths = set()
    candidate_rows = [json.loads(line) for line in (root / 'data/t1/candidates.jsonl').read_text().splitlines() if line.strip()]
    candidate_ids = {row['candidate_id'] for row in candidate_rows}
    assert len(candidate_ids) == len(candidate_rows) == 272
    for row in candidate_rows:
        path = Path('data/t1') / row['path']
        assert path.parts[:3] == ('data', 't1', 'candidates')
        paths.add(str(path))
    for row in cases:
        paths.update(item['path'] for item in row['inputs'])
        paths.add(row['image']['path'])
        if row['image']['bytes'] is not None:
            assert row['image']['bytes'] == (root / row['image']['path']).read_bytes()
        case_dir = root / 'cases' / row['id']
        meta = json.loads((case_dir / 'case.json').read_text())
        assert row['code'] == (case_dir / meta['figure']['source']).read_text()
        assert json.loads(row['grammar']) == json.loads((case_dir / 'omnigrammar.json').read_text())
        assert json.loads(row['bindings']) == meta['bindings']
        assert {b['input_id'] for b in meta['bindings']} <= {r['id'] for r in row['inputs']}
    for row in tables['t1']:
        paths.update(row['inputs'])
        assert row['id'].startswith('q_')
        assert row['group_id'].startswith('equiv_')
        assert row['positive_ids'] and not set(row['positive_ids']) & set(row['negative_ids'])
        assert set(row['positive_ids'] + row['negative_ids']) <= candidate_ids
        assert all(Path(path).parts[:3] == ('data', 't1', 'queries') for path in row['inputs'])
    groups = defaultdict(list)
    for row in tables['t2']:
        paths.update(row['inputs'])
        groups[row['episode_id']].append(row)
        assert row['case_id'] in ids
    assert len(groups) == 253
    assert len(set(tables['t2']['case_id'])) == 243
    assert len(set(tables['t2']['id'])) == 506
    for pair in groups.values():
        assert len(pair) == 2 and {r['compatible'] for r in pair} == {True, False}
        for name in ('question', 'semantics', 'family', 'case_id'):
            assert pair[0][name] == pair[1][name]
        assert [Path(p).name for p in pair[0]['inputs']] == [Path(p).name for p in pair[1]['inputs']]
    for row in tables['t3']:
        paths.update(row['inputs'])
        assert row['reference_id'] in ids
        assert row['prompt'].strip()
    for path in paths:
        assert not Path(path).is_absolute() and '..' not in Path(path).parts
        assert (root / path).is_file(), path
    # Exercise the image decoder, not just the binary Parquet column.
    for index in (0, len(cases) // 2, len(cases) - 1):
        tables['cases'][index]['image'].load()
    print(json.dumps({name: len(table) for name, table in tables.items()}), flush=True)
    print('All asset paths, task pairs and embedded images passed.', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    check(args.root.resolve())
