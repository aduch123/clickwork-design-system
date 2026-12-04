from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).resolve().parents[1]; err=[]; count=0
def ok(name,c):
 global count
 assert c,name
 count+=1;print('PASS',name,flush=True)
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=__import__('os').environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);pg=b.new_page(viewport={'width':1366,'height':900},reduced_motion='no-preference');pg.on('pageerror',lambda e:err.append(str(e)));pg.route('https://**/*',lambda r:r.abort());pg.set_content((p/'index.html').read_text(),wait_until='domcontentloaded');f=pg.frame_locator('#preview');f.locator('.cw-splash').wait_for();ok('normal splash present',f.locator('.cw-splash').is_visible());f.locator('.cw-splash').wait_for(state='hidden',timeout=7000);f.locator('.screen').wait_for();pg.wait_for_timeout(300);ok('normal splash reaches Home',f.locator('.screen').evaluate('(e)=>!e.inert'))
 f.locator('.spot-controls [data-spot-step="1"]').click();pg.wait_for_timeout(350);ok('manual spotlight advances','2 of' in f.locator('.spot-count').inner_text());
 f.locator('[data-nav="Explore"]').click();pg.wait_for_timeout(350);ok('Explore active',f.locator('[data-nav="Explore"]').get_attribute('aria-current')=='page');pg.locator('#device-toggle').click();pg.select_option('#device','tablet');pg.locator('#landscape').click();pg.keyboard.press('Escape');ok('Explore retained on rotation',f.locator('[data-nav="Explore"]').get_attribute('aria-current')=='page');f.locator('[data-nav="Home"]').click();pg.wait_for_timeout(400);ok('spotlight selection retained','2 of' in f.locator('.spot-count').inner_text());
 f.locator('.screen').evaluate('(e)=>e.scrollTop=0');pg.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v21-tablet.png'));pg.locator('#device-toggle').click();pg.select_option('#device','standard');pg.locator('#portrait').click();f.locator('.screen').evaluate('(e)=>e.scrollTop=0');pg.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v21-device-menu.png'));pg.select_option('#text-scale','200');pg.keyboard.press('Escape');pg.wait_for_timeout(150);f.locator('.screen').evaluate('(e)=>e.scrollTop=0');pg.screenshot(path=str(Path(__file__).resolve().parent/'logs'/'clickwork-v21-large-text.png'));ok('large-text dock compact',f.locator('.floating-dock').evaluate('(e)=>e.offsetHeight<110'));ok('no normal-motion JS errors',not err);b.close()
print(count,'checks')
