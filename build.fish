#!/usr/bin/env fish

set app build/release/Xenia.app
swift build -c release --scratch-path build

and rm -rf $app; and mkdir -p $app/Contents/{MacOS, Resources}
and cp build/release/Xenia $app/Contents/MacOS/; and cp Info.plist $app/Contents/

# The status item loads door.svg by name.
and cp Xenia.icon/Assets/door.svg $app/Contents/Resources/
# Info.plist already names the icon.
and xcrun actool Xenia.icon --compile $app/Contents/Resources \
  --platform macosx --minimum-deployment-target 27.0 --app-icon Xenia \
  --output-partial-info-plist (mktemp) --output-format human-readable-text

# Ad hoc signatures lose the Accessibility grant on each build.
and codesign --force --sign "Apple Development" --options runtime $app
