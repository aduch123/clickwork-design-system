from pathlib import Path
from playwright.sync_api import sync_playwright
import os
p=Path(__file__).resolve().parents[1]; count=0;errors=[]
def check(n,v):
 global count
 assert v,n
 count+=1;print('PASS',n,flush=True)
with sync_playwright() as w:
 b=w.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);pg=b.new_page(viewport={'width':390,'height':844},reduced_motion='reduce');pg.on('pageerror',lambda e:errors.append(str(e)));pg.route('https://**/*',lambda r:r.abort());pg.set_content((p/'app.html').read_text(),wait_until='domcontentloaded');pg.locator('.load-veil').wait_for(state='hidden');pg.locator('.load-masked').first.wait_for(state='detached');pg.set_default_timeout(4000)
 def drag(x,y,dx,dy):
  pg.mouse.move(x,y);pg.mouse.down();pg.mouse.move(x+dx,y+dy,steps=10);pg.mouse.up();pg.wait_for_timeout(130)
 def point(sel,xf=.6,yf=.35):
  e=pg.locator(sel).first;e.scroll_into_view_if_needed();pg.wait_for_timeout(100);r=e.bounding_box();return r['x']+r['width']*xf,r['y']+r['height']*yf
 x,y=point('.spotlight');start=pg.locator('.spotlight').get_attribute('data-card-id');drag(x,y,-22,0);check('short deck drag ignored',pg.locator('.spotlight').get_attribute('data-card-id')==start);drag(x,y,-35,90);check('diagonal deck drag ignored',pg.locator('.spotlight').get_attribute('data-card-id')==start);drag(x,y,-105,0);check('horizontal deck drag advances',pg.locator('.spotlight').get_attribute('data-card-id')!=start)
 x,y=point('.recommend .unified',.62,.22);drag(x,y,-105,0);check('job swipe does not reveal actions',pg.locator('.g-revealed').count()==0 and not pg.locator('#detail').evaluate('e=>e.open'));x,y=point('.recommend .unified',.62,.22);pg.mouse.move(x,y);pg.mouse.down();pg.mouse.move(x-30,y+50,steps=5);pg.wait_for_timeout(650);pg.mouse.up();check('moving press does not open menu',not pg.locator('#detail').evaluate('e=>e.open'))
 pg.locator('.screen').evaluate('e=>e.scrollTop=0');pg.wait_for_timeout(150);x,y=point('.rad-headline',.3,.5);drag(x,y,0,120);check('pointer pull starts refresh',pg.evaluate('loadRun?.kind==="refresh"'));pg.wait_for_timeout(2300);check('refresh completes',pg.evaluate('loadRun?.phase!=="running"'))
 pg.locator('[data-activity="appointment"]').click();x,y=point('#detail .drag-handle',.5,.5);drag(x,y,0,160);check('sheet handle dismisses',not pg.locator('#detail').evaluate('e=>e.open'));pg.locator('.screen').evaluate('e=>e.scrollTop=600');pg.locator('[data-nav="Home"]').click();pg.wait_for_timeout(100);check('active Home scrolls to top',pg.locator('.screen').evaluate('e=>e.scrollTop')<2);check('gesture no JS errors',not errors);b.close()
print(count,'passed')
