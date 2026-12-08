import json
import glob
import os

ARB_DIR = os.path.join('lib','l10n')
FR = os.path.join(ARB_DIR,'app_fr.arb')
EN = os.path.join(ARB_DIR,'app_en.arb')
OUT_CSV = os.path.join(ARB_DIR,'translation_export.csv')
OUT_JSON = os.path.join(ARB_DIR,'translation_export.json')

def load_arb(path):
    with open(path, 'r', encoding='utf-8') as f:
        return json.load(f)

fr = load_arb(FR)
en = load_arb(EN)

# Collect keys excluding metadata keys starting with '@' and '@@locale'
keys = sorted(set(k for k in list(fr.keys()) + list(en.keys()) if not k.startswith('@')))

rows = []
for k in keys:
    fr_val = fr.get(k, '')
    en_val = en.get(k, '')
    meta = None
    if '@'+k in fr:
        meta = fr['@'+k]
    elif '@'+k in en:
        meta = en['@'+k]
    description = ''
    placeholders = ''
    if isinstance(meta, dict):
        description = meta.get('description','')
        ph = meta.get('placeholders',{})
        if isinstance(ph, dict):
            placeholders = ','.join(ph.keys())
    rows.append({
        'key': k,
        'fr': fr_val,
        'en': en_val,
        'description': description,
        'placeholders': placeholders,
    })

# Write CSV
with open(OUT_CSV, 'w', encoding='utf-8') as f:
    f.write('key,fr,en,description,placeholders\n')
    for r in rows:
        # escape quotes and commas
        def esc(s):
            if s is None:
                return ''
            s = str(s).replace('"', '""')
            if ',' in s or '\n' in s or '"' in s:
                return '"%s"' % s
            return s
        f.write(f"{esc(r['key'])},{esc(r['fr'])},{esc(r['en'])},{esc(r['description'])},{esc(r['placeholders'])}\n")

# Write JSON
with open(OUT_JSON, 'w', encoding='utf-8') as f:
    json.dump(rows, f, ensure_ascii=False, indent=2)

print('Wrote', OUT_CSV, 'and', OUT_JSON)
