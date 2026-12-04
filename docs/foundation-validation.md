# Foundation validation gate

- Check the immutable reference manifest and generated color file.
- Resolve packages; commit apps/playground/pubspec.lock after successful resolution. Do not upgrade unrelated dependencies.
- Run `flutter analyze` in both package and playground; run all four patched widget tests in playground.
- Build with `--no-web-resources-cdn`; confirm brand images render from package asset namespace and splash completes.
- Compare PoC at 390×844 with original release screenshot; check 320 and tablet orientations and swiping/saving/replay.
- Confirm no changes to production repo. Run CI on the feature branch once remote exists.

These are pending execution gates, not reported passes. This branch should not be called final Flutter Home.
