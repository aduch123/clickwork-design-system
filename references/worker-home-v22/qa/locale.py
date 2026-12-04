from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).resolve().parents[1];checks=[];errors=[]
def ok(n,v):
 assert v,n
 checks.append(n);print('PASS',n,flush=True)
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=__import__('os').environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);page=b.new_page(viewport={'width':1280,'height':920},reduced_motion='reduce');page.on('pageerror',lambda e:errors.append(str(e)));page.route('**/*',lambda r:r.abort());page.set_content((p/'index.html').read_text(),wait_until='domcontentloaded');f=page.frame_locator('#preview');f.locator('.spotlight').wait_for();f.locator('.load-veil').wait_for(state='hidden',timeout=8000)
 def change(l):
  if not page.locator('#devices').is_visible():page.locator('#device-toggle').click()
  page.select_option('#locale',l);page.wait_for_timeout(140);page.keyboard.press('Escape')
 def nav(n):f.locator(f'[data-nav="{n}"]').click();page.wait_for_timeout(100)
 ok('standard default',f.locator('html').evaluate('e=>[innerWidth,innerHeight]')==[390,844]);save=f.locator('.recommend [data-save]').first;save.click();key=save.get_attribute('data-save');change('am');ok('lang metadata',f.locator('html').get_attribute('lang')=='am');ok('translated headline',f.locator('.rad-headline').inner_text()=='ቀጣዩን ሥራዎን ያግኙ።');ok('state preserved',save.get_attribute('aria-pressed')=='true');ok('currency', 'ብር' in f.locator('.spot-pay').inner_text());ok('deadline', 'ቀርቷል' in f.locator('.spot-bottom p').inner_text());f.locator('.screen').evaluate('e=>e.scrollTop=0');page.wait_for_timeout(1650);page.screenshot(path=str(p/'previews'/'clickwork-v19-amharic.png'));print('VISIBLE',f.locator('.screen').inner_text(),flush=True)
 f.locator('[data-deck-open]').click();ok('offer journey',f.locator('[data-recruit-detail]').is_visible());ok('offer action translated', 'ይቀበሉ' in f.locator('[data-rec-action="accept"]').inner_text());change('en');ok('dialog retained',f.locator('#detail[open]').is_visible());ok('English restored',f.locator('[data-rec-action="accept"]').inner_text().startswith('Accept offer'));change('am');f.locator('#detail .close').click();
 f.locator('.editorial-routes [data-filter="regular"]').click();ok('Direct Explore',f.locator('[data-nav="Explore"]').get_attribute('aria-current')=='page');ok('localized results', 'መደበኛ' in f.locator('.disc-result-head h3').inner_text());f.locator('.searchline input').fill('የፕሮጀክት');f.locator('.searchline input').press('Enter');page.wait_for_timeout(150);ok('Amharic query matches',f.locator('.disc-results .unified').count()>=1);ok('query unchanged',f.locator('.searchline input').input_value()=='የፕሮጀክት');nav('Home');
 for d in ['compact','standard','tablet','tablet-large']:
  page.locator('#device-toggle').click();page.select_option('#device',d)
  for orient in ['portrait','landscape']:
   page.locator('#'+orient).click();page.wait_for_timeout(100);ok(d+' '+orient+' screen fit',f.locator('.screen').evaluate('e=>e.scrollWidth<=e.clientWidth+1'))
   if d=='tablet' and orient=='portrait':page.keyboard.press('Escape');f.locator('.screen').evaluate('e=>e.scrollTop=0');page.screenshot(path=str(p/'previews'/'clickwork-v19-tablet.png'));page.locator('#device-toggle').click()
  page.keyboard.press('Escape')
 page.locator('#device-toggle').click();page.select_option('#device','standard');page.locator('#portrait').click();page.select_option('#text-scale','200');page.wait_for_timeout(150);ok('large text fit',f.locator('.screen').evaluate('e=>e.scrollWidth<=e.clientWidth+1'));page.select_option('#text-scale','100');page.keyboard.press('Escape');nav('Profile');f.locator('[data-cw-language-open]').click();f.locator('[data-cw-language="en"]').click();page.wait_for_timeout(100);ok('in-app switch sync',page.locator('#locale').input_value()=='en');nav('Home');ok('English restored home',f.locator('.rad-headline').inner_text()=='Find your next job.');ok('no JS errors',not errors);b.close()
print(len(checks),'passed',errors)
