"""Build Hugging Face Parquet tables from the case directories."""
import argparse
import json
from pathlib import Path

from datasets import Dataset, Features, Image, List, Value


def read(path):
    return json.loads(path.read_text())


def encoded(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'))


def jsonl(path):
    return [json.loads(line) for line in path.read_text().splitlines() if line.strip()]


def records(root):
    cases, t2, t3 = [], [], []
    for directory in sorted((root / 'cases').iterdir()):
        item = read(directory / 'case.json')
        prefix = directory.relative_to(root)
        image_path = directory / item['figure']['preview']
        cases.append({
            'id': item['id'], 'source': item['source']['name'], 'source_url': item['source']['url'],
            'level': item['level'], 'tasks': list(item['tasks']),
            'inputs': [{'id': r['id'], 'path': str(prefix / r['path'])} for r in item['inputs']],
            'image': {'bytes': image_path.read_bytes(), 'path': str(prefix / item['figure']['preview'])},
            'code': (directory / item['figure']['source']).read_text(),
            'grammar': encoded(read(directory / 'omnigrammar.json')),
            'bindings': encoded(item['bindings']),
        })
        for name in item['tasks'].get('t2', []):
            path = directory / name
            task = read(path)
            for sample in task['samples']:
                t2.append({
                    'id': sample['id'], 'case_id': item['id'], 'episode_id': task['id'],
                    'question': task['question'],
                    'inputs': [str((path.parent / p).relative_to(root)) for p in sample['inputs']],
                    'semantics': encoded(task['semantics']),
                    'compatible': sample['compatible'], 'relation': task['relation'],
                    'intervention': task['intervention'], 'design': task.get('design'), 'family': task['family'],
                })
        if 't3' in item['tasks']:
            path = directory / item['tasks']['t3']
            task = read(path)
            inputs = {entry['id']: entry['path'] for entry in item['inputs']}
            t3.append({
                'id': task['id'], 'prompt': task['prompt'],
                'inputs': [str((directory / inputs[data_id]).relative_to(root)) for data_id in task['data_ids']],
                'reference_id': item['id'],
            })

    t1_root = root / 'data' / 't1'
    relevance = {row['query_id']: row for row in jsonl(t1_root / 'relevance.jsonl')}
    t1 = []
    for query in jsonl(t1_root / 'queries.jsonl'):
        query_id = query['query_id']
        labels = relevance[query_id]
        base = t1_root / query['path']
        t1.append({
            'id': query_id,
            'inputs': [str((base / name).relative_to(root)) for name in query['files']],
            'positive_ids': labels['known_positive_ids'],
            'negative_ids': labels['known_negative_ids'],
            'group_id': labels['group_id'],
        })
    return {'cases': cases, 't1': t1, 't2': sorted(t2, key=lambda row: row['id']),
            't3': sorted(t3, key=lambda row: row['id'])}


def build(root, selected):
    tables = records(root)
    string = Value('string')
    features = {
        'cases': Features({
            'id': string, 'source': string, 'source_url': string, 'level': string,
            'tasks': List(string), 'inputs': List({'id': string, 'path': string}),
            'image': Image(), 'code': string, 'grammar': string, 'bindings': string,
        }),
        't1': Features({
            'id': string, 'inputs': List(string), 'positive_ids': List(string),
            'negative_ids': List(string), 'group_id': string,
        }),
        't2': Features({
            'id': string, 'case_id': string, 'episode_id': string, 'question': string,
            'inputs': List(string), 'semantics': string,
            'compatible': Value('bool'), 'relation': string, 'intervention': string,
            'design': string, 'family': string,
        }),
        't3': Features({'id': string, 'prompt': string, 'inputs': List(string), 'reference_id': string}),
    }
    for name, rows in tables.items():
        if name not in selected:
            continue
        data = Dataset.from_list(rows, features=features[name])
        output = root / 'data' / name
        output.mkdir(parents=True, exist_ok=True)
        shards = 5 if name == 'cases' else 1
        for i in range(shards):
            data.shard(shards, i, contiguous=True).to_parquet(
                output / f'test-{i:05d}-of-{shards:05d}.parquet', batch_size=100,
            )
        print(f'{name}: {len(rows)} rows in {shards} shards', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--tables', nargs='+', choices=('cases', 't1', 't2', 't3'),
                        default=('cases', 't1', 't2', 't3'))
    args = parser.parse_args()
    build(args.root, set(args.tables))
