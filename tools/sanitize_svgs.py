import re
import glob
import os

SVG_DIR = os.path.join('assets','illustrations')
pattern = re.compile(r'<metadata[\s\S]*?</metadata>', re.IGNORECASE)
selfclosing = re.compile(r'<metadata\s*/>', re.IGNORECASE)

files = glob.glob(os.path.join(SVG_DIR, '*.svg'))
print('Found', len(files), 'SVG files')
for f in files:
    with open(f, 'r', encoding='utf-8') as fh:
        txt = fh.read()
    new = pattern.sub('', txt)
    new = selfclosing.sub('', new)
    if new != txt:
        with open(f, 'w', encoding='utf-8') as fh:
            fh.write(new)
        print('Cleaned', f)
print('Done')
