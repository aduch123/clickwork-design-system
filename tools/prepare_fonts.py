"""Prepare official OFL fonts locally; never commit font binaries."""
from pathlib import Path
from urllib.parse import quote
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / 'packages/clickwork_ui/fonts'
REV = '4662aa00aa3cbe69de11428b65ead922c2ab9683'
SOURCE = f'https://raw.githubusercontent.com/google/fonts/{REV}/ofl/'
FONTS = {
    'space-grotesk': ('spacegrotesk', 'SpaceGrotesk[wght].ttf'),
    'dm-sans': ('dmsans', 'DMSans[opsz,wght].ttf'),
    'noto-sans-ethiopic': ('notosansethiopic', 'NotoSansEthiopic[wdth,wght].ttf'),
}

def download(path, target, license_text=False):
    request = Request(SOURCE + quote(path, safe='/'), headers={'User-Agent': 'ClickWork-font-setup/1'})
    with urlopen(request, timeout=60) as response:
        data = response.read()
    if license_text:
        if b'SIL OPEN FONT LICENSE' not in data:
            raise ValueError(f'Invalid license: {path}')
    elif data[:4] not in (b'\x00\x01\x00\x00', b'OTTO'):
        raise ValueError(f'Invalid font: {path}')
    target.parent.mkdir(parents=True, exist_ok=True)
    temp = target.with_suffix(target.suffix + '.tmp')
    temp.write_bytes(data)
    temp.replace(target)

if __name__ == '__main__':
    for name, (directory, filename) in FONTS.items():
        download(f'{directory}/{filename}', TARGET / f'{name}.ttf')
        download(f'{directory}/OFL.txt', TARGET / 'licenses' / f'{name}.txt', True)
        print(f'Prepared {name} from pinned Google Fonts source.')
