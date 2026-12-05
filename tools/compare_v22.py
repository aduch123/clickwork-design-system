"""Capture reproducible HTML/Flutter pairs without altering frozen reference files.

Run after preparing fonts and building Flutter web. Reports are evidence, not
an approved golden baseline or a declaration of parity. Splash capture is
wall-clock sampled; measured offsets are recorded, not claimed frame-perfect.
"""
from contextlib import contextmanager
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from threading import Thread
from urllib.parse import urlencode
import argparse
import hashlib
import json
import time

from PIL import Image, ImageChops, ImageDraw, ImageStat
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[1]
FONT_ROOT = ROOT / "packages/clickwork_ui/fonts"
BUILD = ROOT / "apps/playground/build/web"
REFERENCE = "references/worker-home-v22/app.html"
SPLASH_TARGETS = (250, 900, 1500, 2100, 2650, 3500)
# A capture interval must fall within this window on BOTH renderers.
SPLASH_TOLERANCE_MS = 80


class QuietHandler(SimpleHTTPRequestHandler):
    def log_message(self, *args):
        pass


@contextmanager
def server(folder):
    httpd = ThreadingHTTPServer(("127.0.0.1", 0), partial(QuietHandler, directory=str(folder)))
    thread = Thread(target=httpd.serve_forever, daemon=True)
    thread.start()
    try:
        yield f"http://127.0.0.1:{httpd.server_port}"
    finally:
        httpd.shutdown()
        httpd.server_close()
        thread.join()


CASES = [
    {"name": "390-home", "size": (390, 844)},
    {"name": "320-home", "size": (320, 568)},
    {"name": "430-home", "size": (430, 932)},
    {"name": "540-home", "size": (540, 960)},
    {"name": "768-home", "size": (768, 1024)},
    {"name": "844-landscape", "size": (844, 390)},
    {"name": "1100-wide", "size": (1100, 900)},
    {"name": "390-interview", "spot": "interview-1"},
    {"name": "390-invitation", "spot": "invitation-1"},
    {"name": "390-job-spotlight", "spot": "pick-spot"},
    {"name": "390-feed", "y": 560},
    {"name": "390-feed-lower", "y": 980},
    {"name": "390-amharic", "locale": "am"},
    {"name": "390-125-text", "scale": 1.25},
    {"name": "390-150-text", "scale": 1.5},
    {"name": "320-200-text", "size": (320, 568), "scale": 2},
    {"name": "390-reader", "panel": "reader"},
    {"name": "390-appointment", "panel": "appointment"},
    {"name": "390-offer", "panel": "offer"},
    {"name": "390-long", "edge": "long", "scenario": "Long content"},
    {"name": "390-no-pay", "edge": "missing-pay", "scenario": "Undisclosed salary"},
    {"name": "390-identity", "edge": "identity", "scenario": "Private employer"},
    {"name": "390-no-matches", "edge": "no-recommendations", "scenario": "No personalized matches"},
    {"name": "390-empty", "edge": "empty", "scenario": "Empty marketplace"},
    {"name": "390-expired", "edge": "expired", "scenario": "Expired opportunity"},
    {"name": "390-new", "edge": "new", "scenario": "New worker"},
    {"name": "390-busy", "edge": "busy", "scenario": "Busy recruitment"},
    {"name": "390-profile", "edge": "profile", "scenario": "Incomplete profile"},
    {"name": "390-offline-cache", "edge": "offline", "scenario": "Offline with cache"},
    {"name": "390-offline-cold", "edge": "offline-cold", "scenario": "Offline first launch"},
]
FONT_FILES = {
    "Space Grotesk": "space-grotesk.ttf",
    "DM Sans": "dm-sans.ttf",
    "Noto Sans Ethiopic": "noto-sans-ethiopic.ttf",
}


def css_for_fonts(origin):
    return "\n".join(
        f'@font-face {{font-family:"{family}";src:url("{origin}/packages/clickwork_ui/fonts/{file}") format("truetype");font-weight:100 900;font-style:normal;font-display:block;}}'
        for family, file in FONT_FILES.items()
    )


def pair_images(html, flutter, output):
    a, b = Image.open(html).convert("RGB"), Image.open(flutter).convert("RGB")
    if a.size != b.size:
        raise RuntimeError(f"Capture dimensions differ: {a.size}, {b.size}")
    diff = ImageChops.difference(a, b)
    maximum = ImageChops.lighter(ImageChops.lighter(diff.getchannel("R"), diff.getchannel("G")), diff.getchannel("B"))
    histogram = maximum.histogram()
    count = a.width * a.height
    stats = {"size": list(a.size), "mean_rgb_absolute_error": round(sum(ImageStat.Stat(diff).mean) / 3, 4),
             "different_pixels_percent": round(100 * (count - histogram[0]) / count, 4),
             "pixels_over_16_percent": round(100 * sum(histogram[17:]) / count, 4)}
    canvas = Image.new("RGB", (a.width * 3, a.height + 28), "#f5f3ec")
    draw = ImageDraw.Draw(canvas)
    for i, (label, im) in enumerate([("HTML V22", a), ("Flutter", b), ("Absolute RGB difference", diff)]):
        draw.text((i * a.width + 7, 8), label, fill="#052f31")
        canvas.paste(im, (i * a.width, 28))
    canvas.save(output)
    return stats


def configure(page, font_origin, allowed, errors):
    def page_error(error):
        errors.append(str(error))
        print(f"Browser error: {error}", flush=True)
    page.on("pageerror", page_error)
    def route(request):
        url = request.request.url
        if "fonts.googleapis.com" in url:
            request.fulfill(status=200, content_type="text/css", body=css_for_fonts(font_origin))
        elif any(url.startswith(origin + "/") for origin in allowed):
            request.continue_()
        else:
            request.abort()
    page.route("**/*", route)


def html_page(browser, case, html_origin, flutter_origin, errors, *, splash=False):
    width, height = case.get("size", (390, 844))
    page = browser.new_page(viewport={"width": width, "height": height}, device_scale_factor=1,
                            locale="en-US", reduced_motion="no-preference" if splash else "reduce")
    page.set_default_timeout(20000)
    page.set_default_navigation_timeout(20000)
    configure(page, html_origin, (html_origin, flutter_origin), errors)
    # Inject font declarations only into the in-memory response; archive bytes stay frozen.
    def serve_html(route):
        response = route.fetch()
        data = response.text().replace("</head>", "<style>" + css_for_fonts(html_origin) + "</style></head>", 1)
        route.fulfill(response=response, body=data)
    page.route(f"{html_origin}/{REFERENCE}", serve_html)
    page.add_init_script("""window.__qaSplashStart = null;
      new MutationObserver(()=>{if(window.__qaSplashStart===null && document.querySelector('.cw-splash'))window.__qaSplashStart=performance.now()})
      .observe(document,{childList:true,subtree:true});""")
    if splash:
        page.screenshot()  # Warm Chromium's screenshot path before timing starts.
    page.goto(f"{html_origin}/{REFERENCE}", wait_until="domcontentloaded")
    if splash:
        page.wait_for_selector(".cw-splash", state="visible")
        return page
    page.evaluate("""async c => {
      await Promise.all(['Space Grotesk','DM Sans','Noto Sans Ethiopic'].map(f=>document.fonts.load('650 20px "'+f+'"','ClickWork ሥራ')));
      await document.fonts.ready;
      clearLoad();cwSetEdge(c.edge||'standard');cwSetTextScale((c.scale||1)*100);cwSetLocale(c.locale||'en');
      if(c.spot){activeSpotId=c.spot;render();}
      if(c.panel==='reader')showJob('regular',document.querySelector('[data-open="regular"]'));
      if(c.panel==='appointment')openRecruit('appointment',document.querySelector('[data-activity="appointment"]'));
      if(c.panel==='offer')openRecruit('offer-1',document.querySelector('[data-deck-open="offer-1"]'),true,true);
      const sc=document.querySelector('.screen');if(c.y)sc.scrollTop=c.y;
    }""", case)
    page.wait_for_timeout(3500 if case.get("edge", "").startswith("offline") else 350)
    return page


def flutter_page(browser, case, html_origin, flutter_origin, errors, *, splash=False):
    width, height = case.get("size", (390, 844))
    page = browser.new_page(viewport={"width": width, "height": height}, device_scale_factor=1,
                            locale="en-US", reduced_motion="no-preference" if splash else "reduce")
    page.set_default_timeout(20000)
    page.set_default_navigation_timeout(20000)
    configure(page, html_origin, (html_origin, flutter_origin), errors)
    page.add_init_script("""window.__qaFlutterFirstFrame=null;
      window.addEventListener('flutter-first-frame',()=>{window.__qaFlutterFirstFrame=performance.now()},{once:true});""")
    args = {k: case[k] for k in ("spot","locale","scale","panel","scenario","y") if k in case}
    args.update(parity="splash" if splash else "home", motion="normal" if splash else "reduce")
    if splash:
        page.screenshot()  # Warm capture without changing the application clock.
    page.goto(flutter_origin + "/?" + urlencode(args), wait_until="domcontentloaded")
    try:
        page.wait_for_function("document.querySelector('flutter-view') !== null && window.__qaFlutterFirstFrame !== null", timeout=30000)
    except Exception:
        print("Flutter startup diagnostics:", page.evaluate("""() => ({
          language: navigator.language, languages: Array.from(navigator.languages),
          view: !!document.querySelector('flutter-view'), firstFrame: window.__qaFlutterFirstFrame,
          resources: performance.getEntriesByType('resource').map(x=>({name:x.name,status:x.responseStatus}))
        })"""), flush=True)
        raise
    if not splash:
        page.wait_for_timeout(3500 if case.get("edge", "").startswith("offline") else 500)
    return page


def sample_splash(page, key, output, prefix):
    result = {}
    start = page.evaluate(f"window.{key}")
    if start is None:
        raise RuntimeError(f"No splash timing origin: {key}")
    for target in SPLASH_TARGETS:
        now = page.evaluate("performance.now()")
        if start + target > now:
            page.wait_for_timeout(start + target - now)
        before = page.evaluate(f"performance.now()-window.{key}")
        path = output / f"splash-{target}-{prefix}.png"
        page.screenshot(path=str(path))
        after = page.evaluate(f"performance.now()-window.{key}")
        result[str(target)] = {"before_ms": round(before, 1), "after_ms": round(after, 1)}
        print(f"{prefix} splash {target}ms: capture interval {before:.1f}–{after:.1f}ms", flush=True)
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=ROOT / "qa-output/v22")
    parser.add_argument("--quick", action="store_true", help="Standard phone + splash only")
    args = parser.parse_args()
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    assert (BUILD / "index.html").exists(), "Build Flutter web first"
    fonts = {family: hashlib.sha256((FONT_ROOT / file).read_bytes()).hexdigest() for family, file in FONT_FILES.items()}
    # Confirm the actual Flutter assets use the exact same bytes.
    for family, file in FONT_FILES.items():
        asset = BUILD / "assets/packages/clickwork_ui/fonts" / file
        assert hashlib.sha256(asset.read_bytes()).hexdigest() == fonts[family], f"Flutter font mismatch: {family}"
    errors, failures, report, unmatched = [], [], [], []
    with server(ROOT) as html_origin, server(BUILD) as flutter_origin, sync_playwright() as pw:
        browser = pw.chromium.launch(args=["--no-sandbox"])
        cases = CASES[:1] if args.quick else CASES
        print(f"Starting {'quick' if args.quick else 'full'} comparison: {len(cases)} UI cases plus splash", flush=True)
        for index, case in enumerate(cases, 1):
            name = case["name"]
            print(f"[{index}/{len(cases)}] {name}: capturing HTML", flush=True)
            a = b = None
            try:
                a = html_page(browser, case, html_origin, flutter_origin, errors)
                print(f"[{index}/{len(cases)}] {name}: capturing Flutter", flush=True)
                b = flutter_page(browser, case, html_origin, flutter_origin, errors)
                ap, bp = out / f"{name}-html.png", out / f"{name}-flutter.png"
                a.screenshot(path=str(ap))
                b.screenshot(path=str(bp))
                stats = pair_images(ap, bp, out / f"{name}-comparison.png")
                report.append({"case": name, **stats})
                print(name, stats, flush=True)
            except Exception as error:
                failures.append(f"{name}: {error}")
                print(failures[-1], flush=True)
            finally:
                # Also close contexts created by a factory that raised before returning.
                for context in list(browser.contexts):
                    context.close()
        timing = {}
        for prefix, factory, key in (("html", html_page, "__qaSplashStart"), ("flutter", flutter_page, "__qaFlutterFirstFrame")):
            print(f"Capturing {prefix} splash checkpoints", flush=True)
            p = None
            try:
                p = factory(browser, {}, html_origin, flutter_origin, errors, splash=True)
                timing[prefix] = sample_splash(p, key, out, prefix)
            except Exception as error:
                failures.append(f"splash {prefix}: {error}")
            finally:
                for context in list(browser.contexts):
                    context.close()
        for target in SPLASH_TARGETS:
            a, b = out / f"splash-{target}-html.png", out / f"splash-{target}-flutter.png"
            if a.exists() and b.exists():
                intervals = [timing.get(prefix, {}).get(str(target)) for prefix in ("html", "flutter")]
                matched = all(interval is not None and
                              interval["before_ms"] >= target - SPLASH_TOLERANCE_MS and
                              interval["after_ms"] <= target + SPLASH_TOLERANCE_MS
                              for interval in intervals)
                # Preserve the raw evidence, but never score an unmatched pair as parity evidence.
                if matched:
                    stats = pair_images(a, b, out / f"splash-{target}-comparison.png")
                    report.append({"case": f"splash-{target}", **stats})
                else:
                    unmatched.append({"target_ms": target, "html": intervals[0], "flutter": intervals[1]})
                    pair_images(a, b, out / f"splash-{target}-UNMATCHED.png")
                    print(f"Splash {target}ms excluded from scored comparisons: {intervals}", flush=True)
        browser.close()
    result = {"font_sha256": fonts, "captures": report, "splash_actual_ms": timing, "capture_failures": failures, "browser_errors": errors, "unmatched_splash_samples": unmatched, "splash_tolerance_ms": SPLASH_TOLERANCE_MS,
              "note": "Differences are diagnostic, not approved tolerances. Splash timestamps are sampled, not deterministic frame clocks."}
    (out / "report.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
    lines = ["# V22 / Flutter rendered comparison", "", "No parity sign-off is inferred from successful capture.", "",
             "| Case | Different pixels | >16 RGB delta | Mean RGB absolute error |", "|---|---:|---:|---:|"]
    for row in report:
        lines.append(f"| {row['case']} | {row['different_pixels_percent']}% | {row['pixels_over_16_percent']}% | {row['mean_rgb_absolute_error']} |")
    lines += ["", "## Splash timing exclusions", f"Capture intervals must both fit target ±{SPLASH_TOLERANCE_MS} ms. Unmatched images are diagnostic only.", *([f"- {row['target_ms']}ms: HTML {row['html']}; Flutter {row['flutter']}" for row in unmatched] or ["None"])]
    lines += ["", "## Capture failures", *(["- " + s for s in failures] or ["None"]), "", "## Browser errors", *(["- " + s for s in errors] or ["None"])]
    (out / "report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    if failures or errors:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
