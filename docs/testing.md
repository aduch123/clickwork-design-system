# Testing and acceptance

V22 historical evidence: 254 passing assertions recorded across nine suites; eight suites completed, splash logged 17 assertions but timed out on shutdown. Twelve matched screenshots pixel-identical to V21 with fallback fonts. See archived REGRESSION-REPORT, BUG-REGISTER and ACCEPTANCE-CHECKLIST. These are **HTML** results, not Flutter results.

Flutter PoC: user reported dependency resolution, analyzer success and two of three initial tests passed. Layout patch was supplied; local release displayed successfully in Chrome and user approved smoothness/feasibility. Patched widget test output is not confirmed. System RAM increased 3.7 to 4.7 GiB, not a per-tab measurement.

New PR gates: token generator check, flutter analyze, flutter test, local-resource release build. Before declaring any port equivalent, compare against reference at identical logical viewport and actual fonts; test interaction semantics, devices, text scales, languages, scenarios, reduced motion and state transitions. Add native widget/integration/golden tests rather than treating browser tests as interchangeable. Goldens require controlled fonts/renderers and explicit approval. Critical/major defects block migration sign-off. Track physical device, native screen reader, language review and backend gates separately.

Historical HTML tests: run from references/worker-home-v22 with a Python venv and qa/run.py. Do not regenerate historical evidence in place; use a disposable copy when rerunning.
