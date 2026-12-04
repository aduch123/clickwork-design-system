from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).resolve().parents[1];checks=[];errors=[]
def ok(n,v):
 assert v,n
 checks.append(n);print('PASS',n,flush=True)
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=__import__('os').environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);page=b.new_page(viewport={'width':1280,'height':920},reduced_motion='reduce');page.on('pageerror',lambda e:errors.append(str(e)));page.route('**/*',lambda r:r.abort());page.set_content((p/'index.html').read_text(),wait_until='domcontentloaded');f=page.frame_locator('#preview');f.locator('.spotlight').wait_for();f.locator('.load-veil').wait_for(state='hidden',timeout=8000)
 def panel(which):
  if not page.locator('#'+('edge-panel' if which=='edge' else 'devices')).is_visible():page.locator('#'+which+'-toggle').click()
 def scenario(k):
  panel('edge');page.select_option('#edge-select',k);page.wait_for_timeout(150);page.keyboard.press('Escape');ok(k+' selected',f.locator('html').get_attribute('data-edge')==k)
 def device(k,lang='en',scale='100'):
  panel('device');page.select_option('#device',k);page.select_option('#locale',lang);page.select_option('#text-scale',scale);page.keyboard.press('Escape');page.wait_for_timeout(130)
 def nav(k):f.locator(f'[data-nav="{k}"]').click();page.wait_for_timeout(100)
 def fit():return f.locator('.screen').evaluate('e=>e.scrollWidth<=e.clientWidth+1')
 def shot(name,sel=None):
  if sel:f.locator(sel).first.scroll_into_view_if_needed();page.wait_for_timeout(100)
  page.locator('#shell').screenshot(path=str(p/'previews'/('v21-'+name+'.png')))
 ok('390 x 844 default',f.locator('html').evaluate('e=>[innerWidth,innerHeight]')==[390,844]);ok('initial offer',f.locator('.spotlight').get_attribute('data-kind')=='offer')
 scenario('long');ok('full long title',len(f.locator('.spot-title').inner_text())>80);ok('long phone fit',fit());shot('long');f.locator('.recommend .job-title').first.click();ok('reader full title',len(f.locator('.detail-hero h2').inner_text())>80);f.locator('#detail .close').click()
 scenario('missing-pay');ok('spot missing pay',f.locator('.spot-pay').inner_text()=='Compensation not disclosed');ok('two unknown salary listings',f.locator('.recommend .cw-pay-unknown').count()==2);ok('no invented unit', 'ETB' not in f.locator('.spot-pay').inner_text());shot('missing-pay','.recommend .unified');
 scenario('identity');ok('initial fallback',f.locator('.recommend .identity').first.inner_text()=='BS');ok('private employer',f.locator('.recommend .owner').nth(1).inner_text().startswith('Employer undisclosed'));ok('no private photo',f.locator('.recommend .identity').nth(1).locator('img').count()==0);shot('identity','.recommend .unified')
 scenario('no-recommendations');ok('no recommendation cards',f.locator('.recommend .unified').count()==0);ok('helpful empty',f.locator('.recommend .cw-state-card').is_visible());f.locator('[data-feed="latest"]').click();ok('latest jobs still available',f.locator('.recommend .unified').count()==3);f.locator('[data-feed="for-you"]').click();f.locator('.recommend .cw-state-card button').click();ok('explore still available',f.locator('.disc-results .unified').count()==5)
 scenario('empty');ok('no spotlight',f.locator('.cw-quiet-spot').is_visible());ok('empty marketplace home',f.locator('.recommend .cw-state-card h3').inner_text()=='No open opportunities right now');shot('empty');nav('Explore');ok('empty marketplace explore',f.locator('.disc-results .unified').count()==0);ok('no circular clear CTA',f.locator('.disc-results .cw-state-card button').get_attribute('data-edge-refresh') is not None)
 scenario('expired');ok('expired offer absent',f.locator('body').evaluate('()=>!rankedDeck().some(x=>x.id==="offer-1")'));ok('expired job absent home',f.locator('.recommend [data-gesture-job="regular"]').count()==0);nav('Explore');ok('expired job absent explore',f.locator('[data-gesture-job="regular"]').count()==0);nav('My work');ok('expired saved remains',f.locator('[data-expired=true]').count()==1);shot('expired');f.locator('[data-expired] .job-title').click();ok('expired reader explicit',f.locator('.cw-expired-notice').is_visible());f.locator('#detail .close').click()
 scenario('new');ok('no fabricated activity',f.locator('.activity-list').count()==0);ok('new guidance',f.locator('.cw-state-card h3').inner_text()=='Your activity starts here');shot('new','.cw-state-card')
 scenario('busy');print('DECK COUNT',repr(f.locator('.spot-count').inner_text()),f.locator('body').evaluate('()=>rankedDeck().length'),flush=True);ok('12 deck items',f.locator('body').evaluate('()=>rankedDeck().length')==12);ok('15 updates',f.locator('.cw-more-updates small').inner_text()=='15 updates');ok('home activity capped',f.locator('.activity-list .agenda-row').count()==3);shot('busy','.activity');f.locator('.cw-more-updates').click();ok('full list',f.locator('#detail .sheet-results [data-activity]').count()==15);f.locator('#detail [data-activity="busy-11"]').click();ok('late entry works',f.locator('[data-recruit-detail="busy-11"]').is_visible());f.locator('#detail .close').click()
 scenario('profile');ok('optional profile guidance',f.locator('[data-edge-profile]').is_visible());shot('profile','.cw-state-card');f.locator('[data-edge-profile]').click();f.locator('#cw-profile-form input').fill('Graphic design');f.locator('#cw-profile-form button').click();ok('completion dismisses guidance',f.locator('[data-edge-profile]').count()==0);ok('browsing available',f.locator('.recommend .unified').count()==3);nav('Profile');ok('occupation preference retained',f.locator('.dest-empty [data-cw-no-translate]').inner_text()=='Graphic design');nav('Home')
 scenario('offline');f.locator('.load-banner [data-load-retry]').wait_for(timeout=7000);ok('cache retained',f.locator('.recommend .unified').count()==3);shot('offline');panel('edge');page.select_option('#edge-network','ok');page.keyboard.press('Escape');f.locator('.load-banner [data-load-retry]').click();page.wait_for_timeout(2400);ok('retry succeeds',f.locator('.load-banner').inner_text().startswith('You’re up to date'))
 scenario('offline-cold');f.locator('.load-veil [data-load-retry]').wait_for(timeout=7000);ok('initial failure recovery',f.locator('.load-veil [data-load-retry]').is_visible());panel('edge');page.select_option('#edge-network','ok');page.keyboard.press('Escape');f.locator('.load-veil [data-load-retry]').click();f.locator('.load-veil').wait_for(state='hidden',timeout=8000);ok('cold retry succeeds',f.locator('.spotlight').is_visible())
 for k in ['long','missing-pay','identity','empty','busy','profile']:
  scenario(k)
  for d,l,s in [('compact','en','100'),('standard','am','200'),('tablet','am','100')]:
   device(d,l,s);ok(k+' '+d+' '+l+' '+s+' fit',fit())
  device('standard')
 scenario('standard');ok('standard restored',f.locator('.spot-title').inner_text()=='Office Administrator');ok('baseline feed restored',f.locator('.recommend .unified').count()==3);panel('edge');page.screenshot(path=str(p/'previews'/'v20-scenario-menu.png'));ok('no JS errors',not errors);b.close()
print(len(checks),'passed',errors)
