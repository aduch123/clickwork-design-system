"""Run all V22 suites, preserving stdout and exit status for each suite."""
from pathlib import Path
import os, sys, subprocess, shutil
qa=Path(__file__).resolve().parent
logs=qa/'logs';logs.mkdir(exist_ok=True)
env=os.environ.copy()
if not env.get('CHROMIUM_PATH'):
    binary=shutil.which('chromium') or shutil.which('chromium-browser') or shutil.which('google-chrome')
    if not binary:
        from playwright.sync_api import sync_playwright
        with sync_playwright() as p: binary=p.chromium.executable_path
    env['CHROMIUM_PATH']=binary
suites=['edge','locale','device','journeys','recruitment','gestures','motion','visual','splash']
failed=[]
for suite in suites:
    with (logs/f'{suite}.log').open('w') as out:
        try:
            result=subprocess.run([sys.executable,str(qa/f'{suite}.py')],env=env,stdout=out,stderr=subprocess.STDOUT,timeout=180)
            status='PASS' if result.returncode==0 else f'FAIL (exit {result.returncode})'
        except subprocess.TimeoutExpired: status='TIMEOUT'
    print(suite,status,flush=True)
    if status!='PASS':failed.append(suite)
raise SystemExit(bool(failed))
