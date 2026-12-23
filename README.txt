Physics Engine - iOS app project
================================
This folder is an Xcode project description for the game: a WKWebView that
runs the whole game offline from the bundled "www" folder (no internet needed).

You need a Mac with Xcode 15+ and an Apple ID (a free one works for installing
on your own iPhone for 7 days; a paid developer account makes a real .ipa).

1. Install XcodeGen once:        brew install xcodegen
2. In this folder run:           xcodegen generate
3. Open PhysicsEngine.xcodeproj, click the project > Signing & Capabilities,
   choose your Team, and change the Bundle Identifier to something unique.
4. Plug in your iPhone (or pick a simulator) and press Run.

To get an .ipa file:  Product > Archive > Distribute App > Ad Hoc / Development
(or "Release Testing"), then export. A signed .ipa can only be made with your
own Apple signing certificate, which is why it isn't included here.

The app icon is PhysicsEngine/Assets.xcassets/AppIcon.appiconset/icon-1024.png
(source: icon.svg).


Building with GitHub (no Mac needed)
------------------------------------
1. Put this whole folder in a new GitHub repository (unzip the three models_*.zip files into www/ first;
   the largest file is 14.5 MB so normal git is fine).
2. Push to the main branch. The workflow in .github/workflows/build-ipa.yml runs on a macOS runner.
3. Open the repository's Actions tab, open the finished run, and download "PhysicsEngine-unsigned-ipa".
4. That .ipa is UNSIGNED. Install it with a sideloading tool that signs it with your Apple ID
   (AltStore, Sideloadly, or TrollStore on supported devices).
