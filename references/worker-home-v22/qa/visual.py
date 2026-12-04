from pathlib import Path
from playwright.sync_api import sync_playwright
from PIL import Image, ImageChops
import os, re, json, hashlib
p=Path(__file__).resolve().parents[1]; out=p/'qa/logs/visual';out.mkdir(exist_ok=True); old=(p/'qa/reference/v21-app.html').read_text();new=(p/'app.html').read_text(); count=0; errors=[]
def check(n,v):
 global count
 assert v,n
 count+=1;print('PASS',n,flush=True)
check('all CSS identical to V21',re.findall(r'<style[^>]*>.*?</style>',old,re.S)==re.findall(r'<style[^>]*>.*?</style>',new,re.S))
check('embedded app equals standalone',json.loads(re.search(r'<script type="application/json" id="cw-app-source">(.*?)</script>',(p/'index.html').read_text(),re.S)[1])==new)
with sync_playwright() as w:
 b=w.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox'])
 for width,height in [(320,568),(390,844),(768,1024),(1280,800)]:
  for label,src in [('v21',old),('v22',new)]:
   pg=b.new_page(viewport={'width':width,'height':height},reduced_motion='reduce');pg.on('pageerror',lambda e:errors.append(str(e)));pg.route('**/*',lambda r:r.abort());pg.set_content(src,wait_until='domcontentloaded');pg.locator('.load-veil').wait_for(state='hidden');pg.locator('.load-masked').first.wait_for(state='detached');pg.wait_for_timeout(250)
   for area,selector in [('home',None),('activity','.activity'),('feed','.recommend')]:
    if selector:pg.locator('.screen').evaluate('(e,s)=>e.scrollTop=e.querySelector(s).offsetTop-4',selector)
    pg.wait_for_timeout(150);pg.screenshot(path=str(out/f'{label}-{width}-{area}.png'),animations='disabled')
   pg.close()
  for area in ['home','activity','feed']:
   a=Image.open(out/f'v21-{width}-{area}.png').convert('RGB');c=Image.open(out/f'v22-{width}-{area}.png').convert('RGB');diff=ImageChops.difference(a,c);check(f'{width} {area} pixel identical',diff.getbbox() is None)
 check('visual no JS errors',not errors);b.close()
print(count,'passed')
