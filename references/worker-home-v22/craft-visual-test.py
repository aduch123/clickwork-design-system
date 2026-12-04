from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).resolve().parent; old=p.with_name('clickwork-worker-home-v20'); out=p/'previews'
checks=[];errs=[]
def ok(n,c):
 assert c,n
 checks.append(n);print('PASS',n,flush=True)
with sync_playwright() as w:
 b=w.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox']);
 for label,src in [('v20',old),('v21',p)]:
  for width,height in [(390,844),(768,1024),(1280,800)]:
   pg=b.new_page(viewport={'width':width,'height':height},reduced_motion='reduce');pg.on('pageerror',lambda e:errs.append(str(e)));pg.route('**/*',lambda r:r.abort());pg.set_content((src/'app.html').read_text(),wait_until='domcontentloaded');pg.locator('.load-veil').wait_for(state='hidden',timeout=7000);pg.locator('.load-masked').first.wait_for(state='detached',timeout=9000);pg.wait_for_timeout(150);pg.screenshot(path=str(out/f'{label}-{width}-home.png'));ok(f'{label} {width} fit',pg.locator('.screen').evaluate('e=>e.scrollWidth<=e.clientWidth+1'));pg.locator('.screen').evaluate('e=>e.scrollTop=e.querySelector(".activity").offsetTop-8');pg.wait_for_timeout(150);pg.screenshot(path=str(out/f'{label}-{width}-activity.png'));pg.locator('.screen').evaluate('e=>e.scrollTop=e.querySelector(".recommend").offsetTop-4');pg.wait_for_timeout(150);pg.screenshot(path=str(out/f'{label}-{width}-feed.png'));pg.close()
 ok('no capture errors',not errs);b.close()
print(len(checks),'passed')
