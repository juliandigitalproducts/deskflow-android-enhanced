# Build, CI & release signing

This text was taken over unchanged from the previous README so that the build information is preserved.

Paths and links in the excerpted README text are relative to the repository root, not to `docs/`.

### Build manually

1. Clone the repository:
   ```bash
   git clone https://git.juliandigitalproducts.de/jdaniels/Deskflow-Android-Enhanced.git
   ```
   Public mirror with a linear history on top of upstream:
   `https://github.com/juliandigitalproducts/deskflow-android-enhanced`.
2. Build the APKs (requires JDK 17 & the Android SDK):
   ```bash
   ./gradlew :app:assembleRelease
   ```
   One APK per ABI (`arm64-v8a`, `armeabi-v7a`; no universal APK, no x86) is written to
   `app/build/outputs/apk/release/`, renamed copies (`Deskflow-Android-Enhanced-<abi>-<version>.apk`) to
   `app/build/outputs/apk-ready/release/`. `./gradlew :app:bundleRelease` builds the Play Store bundle
   `Deskflow-Android-Enhanced-PlayStore-<version>.aab` (in `app/build/outputs/bundle-ready/release/`).
   Alternatively open the project in Android Studio, then build and run the app on your device.

## Release signing

Release builds are signed only with the release key – from four environment variables or
`../deskflow-release.keystore.properties` next to the repository. Releases are built by the Forgejo CI
(`.forgejo/workflows/android.yml`): a push to `main` releases the version in `version.properties` if it has no tag
yet, otherwise it raises the patch version; it signs the APKs and the AAB with the `DESKFLOW_*` repository secrets,
checks the certificate, and publishes the two APKs plus the license files as a release (the files every release must
contain are listed in `release-plattformen.txt`; the release text is the matching `## <version>` section of
`CHANGELOG.md`). Before the release, `.forgejo/github-publish/release-dateien.sh` checks that exactly these files are
there, writes `SHA256SUMS.txt` and signs it with minisign (`SHA256SUMS.txt.minisig`, public key `minisign.pub`);
without a valid signature there is no release. The AAB is never part of the public release: it only goes into a
private repository for a later Play Store upload, and this step never blocks the release. Other branches only run the
unit tests and a debug build, without the key.

Signierschlüssel liegen in der internen Schlüsselablage (Einrichtungsassistent, nur Administratoren); die
Android-Release-Schlüssel stammen vom Neustart am 12.11.2026 (Deskflow: seit 1.1.0 unverändert) und bleiben gleich;
der minisign-Schlüssel ist seit 30.11.2026 neu.

## Version

`version.properties` is the only place for the version: `versionName` (X.Y.Z) and the base `versionCode`, which goes
up by one with every release. The outputs get `base*10+1` (armeabi-v7a), `base*10+2` (arm64-v8a) and `base*10+3`
(AAB). `scripts/bump-version.sh patch|minor|major` raises the version, `scripts/bump-version.sh set X.Y.Z` sets one
(and renames the newest `CHANGELOG.md` section). Up to 1.1.7 the code was derived from the version name (10107 =
1.1.7); 1.1.8 continues with base 10108.
Without a key the release build **stops**; it never falls back to the public debug key. Since 1.1.0 the
app id is `de.juliandigitalproducts.deskflow` (before: `org.tfv.deskflow`, same as upstream), so it installs
next to the old app; set it up once again and uninstall the old one.

Gradle reads `DESKFLOW_KEYSTORE_FILE` (absolute path to `deskflow-release.jks`), `DESKFLOW_KEYSTORE_PASSWORD`,
`DESKFLOW_KEY_ALIAS` and `DESKFLOW_KEY_PASSWORD`.

Keep the `.jks` file and its passwords safe and **out of git** — losing them means you can't ship
signed updates that install over an existing install.
