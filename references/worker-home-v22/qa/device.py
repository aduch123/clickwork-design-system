from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).resolve().parents[1]; checks=[]; errors=[]
def ok(label,cond):
 assert cond,label
 checks.append(label);print('PASS',label,flush=True)
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=__import__('os').environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox'])
 page=b.new_page(viewport={'width':1280,'height':920},reduced_motion='reduce');page.on('pageerror',lambda e:errors.append(str(e)))
 def route(r):
  from urllib.parse import urlparse
  name=urlparse(r.request.url).path.lstrip('/') or 'index.html'
  if r.request.url.startswith('http://cw.test/') and (p/name).is_file():r.fulfill(path=str(p/name))
  else:r.abort()
 page.route('**/*',route);page.set_content((p/'index.html').read_text(),wait_until='domcontentloaded');frame=page.frame_locator('#preview');frame.locator('.spotlight').wait_for();frame.locator('.load-veil').wait_for(state='hidden',timeout=8000);page.wait_for_timeout(350)
 def dim():return frame.locator('html').evaluate('(e)=>[innerWidth,innerHeight]')
 ok('default 390 × 844',dim()==[390,844]);ok('closed device menu',not page.locator('#devices').is_visible());page.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v18-default.png'))
 # bookmark before resizing and preserve
 save=frame.locator('.recommend [data-save]').first;save.click();key=save.get_attribute('data-save');ok('bookmark selected',save.get_attribute('aria-pressed')=='true')
 page.locator('#device-toggle').click();ok('dropdown keyboard focus',page.locator('#device').evaluate('(e)=>e===document.activeElement'));page.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v18-device-menu.png'))
 for d,(w,h) in {'compact':(320,568),'standard':(390,844),'large':(430,932),'expanded':(540,960),'tablet':(768,1024),'tablet-large':(800,1280)}.items():
  page.select_option('#device',d);page.locator('#portrait').click();page.wait_for_timeout(60);ok(d+' portrait',dim()==[w,h]);page.locator('#landscape').click();page.wait_for_timeout(60);ok(d+' landscape',dim()==[h,w]);ok(d+' no horizontal screen overflow',frame.locator('.screen').evaluate('(e)=>e.scrollWidth<=e.clientWidth+1'))
 page.select_option('#device','tablet');page.locator('#landscape').click();page.keyboard.press('Escape');ok('Escape closes menu',not page.locator('#devices').is_visible());ok('saved state persists',frame.locator(f'.recommend [data-save="{key}"]').get_attribute('aria-pressed')=='true');page.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v18-tablet.png'))
 page.locator('#device-toggle').click();page.select_option('#device','window');ok('window orientation disabled',page.locator('#landscape').is_disabled());ok('fit current window',dim()[0]>1000);page.select_option('#device','standard');page.locator('#portrait').click();page.keyboard.press('Escape');
 # dialog focus and naming
 frame.locator('.recommend [data-open]').first.click();frame.locator('#detail[open]').wait_for();ok('dialog named by content heading',frame.locator('#detail').get_attribute('aria-labelledby')=='cw-dialog-title');ok('dialog heading focus',frame.locator('#cw-dialog-title').evaluate('(e)=>document.activeElement===e'));frame.locator('#detail .close').click();frame.locator('#detail[open]').wait_for(state='hidden');
 # 150 and 200 text scale, ensure no horizontal scrolling at 390 and 320
 for d in ['standard','compact']:
  page.locator('#device-toggle').click();page.select_option('#device',d)
  for scale in ['125','150','200']:
   page.select_option('#text-scale',scale);page.wait_for_timeout(120);ok(f'{d} {scale}% root text scaling',frame.locator('html').evaluate('(e)=>parseFloat(getComputedStyle(e).fontSize)')==16*int(scale)/100);ok(f'{d} {scale}% horizontal screen fit',frame.locator('.screen').evaluate('(e)=>e.scrollWidth<=e.clientWidth+1'));ok(f'{d} {scale}% navigation height',frame.locator('.floating-dock').evaluate('(e)=>e.offsetHeight<110'))
  page.keyboard.press('Escape');
  if d=='standard':page.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v18-large-text.png'))
 page.locator('#device-toggle').click();page.select_option('#text-scale','100');page.select_option('#device','standard');page.keyboard.press('Escape');page.wait_for_timeout(100)
 ok('no errors',not errors);b.close()
print(f'{len(checks)} passed; JS errors {errors}')
