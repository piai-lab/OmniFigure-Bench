"""Build Hugging Face Parquet tables from the case directories."""
import argparse
import json
from pathlib import Path

from datasets import Dataset, Features, Image, List, Value


def read(path):
    return json.loads(path.read_text())


def encoded(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'))


def records(root):
    cases, t1, t2 = [], [], []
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
        if 't1' in item['tasks']:
            path = directory / item['tasks']['t1']
            task = read(path)
            t1.append({'id': task['id'], 'inputs': [str((path.parent / p).relative_to(root)) for p in task['inputs']], 'answer_id': item['id']})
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
    return {'cases': cases, 't1': t1, 't2': sorted(t2, key=lambda row: row['id'])}


def build(root):
    tables = records(root)
    string = Value('string')
    features = {
        'cases': Features({
            'id': string, 'source': string, 'source_url': string, 'level': string,
            'tasks': List(string), 'inputs': List({'id': string, 'path': string}),
            'image': Image(), 'code': string, 'grammar': string, 'bindings': string,
        }),
        't1': Features({'id': string, 'inputs': List(string), 'answer_id': string}),
        't2': Features({
            'id': string, 'case_id': string, 'episode_id': string, 'question': string,
            'inputs': List(string), 'semantics': string,
            'compatible': Value('bool'), 'relation': string, 'intervention': string,
            'design': string, 'family': string,
        }),
    }
    for name, rows in tables.items():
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
    build(parser.parse_args().root)
