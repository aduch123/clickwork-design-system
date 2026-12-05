# Testing and acceptance

V22 historical evidence: 254 passing assertions recorded across nine suites; eight suites completed, splash logged 17 assertions but timed out on shutdown. Twelve matched screenshots pixel-identical to V21 with fallback fonts. See archived REGRESSION-REPORT, BUG-REGISTER and ACCEPTANCE-CHECKLIST. These are **HTML** results, not Flutter results.

Flutter PoC: user reported dependency resolution, analyzer success and two of three initial tests passed. Layout patch was supplied; local release displayed successfully in Chrome and user approved smoothness/feasibility. Patched widget test output is not confirmed. System RAM increased 3.7 to 4.7 GiB, not a per-tab measurement.

New PR gates: token generator check, flutter analyze, flutter test, local-resource release build. Before declaring any port equivalent, compare against reference at identical logical viewport and actual fonts; test interaction semantics, devices, text scales, languages, scenarios, reduced motion and state transitions. Add native widget/integration/golden tests rather than treating browser tests as interchangeable. Goldens require controlled fonts/renderers and explicit approval. Critical/major defects block migration sign-off. Track physical device, native screen reader, language review and backend gates separately.

Historical HTML tests: run from references/worker-home-v22 with a Python venv and qa/run.py. Do not regenerate historical evidence in place; use a disposable copy when rerunning.

## Rendered parity evidence

The preview-only `?parity=home` and `?parity=splash` routes render a raw logical viewport without the surrounding device lab. Normal preview behavior is unchanged. `tools/compare_v22.py` runs HTML V22 and the Flutter web build in Chromium at DPR 1, injects the pinned font CSS into the in-memory HTML response, verifies identical font file hashes in Flutter's bundle, and saves HTML, Flutter and absolute-RGB difference PNGs plus metrics. It covers device sizes, spotlight, feed scroll, languages, text sizes, Reader, recruitment and the 12 reference data scenarios. Splash samples record actual elapsed times; these are not deterministic frame tests. Compare differences by component, not solely by aggregate percentage. A successful capture is not visual approval. No approved goldens are replaced. CI uploads the separate `clickwork-v22-rendered-comparison` artifact. Local run: after release build, install Playwright and Pillow in a venv, install Chromium via Playwright, and run `python tools/compare_v22.py --quick` or omit `--quick` for the full suite. Output lives in `qa-output/v22/`; do not commit it.

## Current verification and cadence

See root PROGRESS.md for current verified head/run. The original PoC section above is historical. Routine CI checks tokens/reference hashes, shared/playground analyzer, widget tests, release web build and quick capture; full suite manual where available. For splash sample before/after timestamps, exclude out-of-window ±80ms pairs from metrics (diagnostic only). Successful capture does not mean exact parity. Use consolidated owner review and physical-device/native verification; do not spend every iteration polling CI or block independent implementation on fine-detail measurements.
