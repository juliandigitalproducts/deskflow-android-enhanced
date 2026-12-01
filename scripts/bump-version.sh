#! /bin/bash

#
# MIT License
#
# Copyright (c) 2025 Jonathan Glanz
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#

# Changed for release 1.1.8 (juliandigitalproducts): version.properties holds only versionName and the base
# versionCode; the code is no longer derived from the name (app/build.gradle.kts: base*10+1/+2/+3 per output).
#   bump-version.sh major|minor|patch  next version, versionCode base +1
#   bump-version.sh set X.Y.Z          set exactly this version, versionCode base +1, and rename the newest
#                                      "## <version>" section of CHANGELOG.md to the new version
set -euo pipefail

VERSION_TYPE=${1:-}
if ! [[ "$VERSION_TYPE" =~ ^(major|minor|patch|set)$ ]] || { [ "$VERSION_TYPE" = set ] && ! [[ "${2:-}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; }; then
  echo "Usage: $0 {major|minor|patch} | $0 set X.Y.Z"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
VERSION_PROPS="${ROOT_DIR}/version.properties"
CHANGELOG="${ROOT_DIR}/CHANGELOG.md"
OLD_VERSION=$(sed -n 's/^versionName=//p' "$VERSION_PROPS")
OLD_CODE=$(sed -n 's/^versionCode=//p' "$VERSION_PROPS")
[[ "$OLD_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ && "$OLD_CODE" =~ ^[0-9]+$ ]] || { echo "Invalid $VERSION_PROPS"; exit 1; }
IFS=. read -r MAJOR MINOR PATCH <<< "$OLD_VERSION"

if [ "$VERSION_TYPE" = "set" ]; then
  VERSION=$2
elif [ "$VERSION_TYPE" = "major" ]; then
  VERSION="$((MAJOR + 1)).0.0"
elif [ "$VERSION_TYPE" = "minor" ]; then
  VERSION="$MAJOR.$((MINOR + 1)).0"
else
  VERSION="$MAJOR.$MINOR.$((PATCH + 1))"
fi
VERSION_CODE=$((OLD_CODE + 1))

# Keep the comment header, replace only the two values.
tmp="$VERSION_PROPS.tmp"
sed -e "s/^versionName=.*/versionName=$VERSION/" -e "s/^versionCode=.*/versionCode=$VERSION_CODE/" "$VERSION_PROPS" > "$tmp"
mv "$tmp" "$VERSION_PROPS"

if [ "$VERSION_TYPE" = "set" ] && [ -f "$CHANGELOG" ]; then
  # first "## X.Y.Z" heading → "## <new version>"
  awk -v v="$VERSION" '!done && /^## [0-9]+\.[0-9]+\.[0-9]+[[:space:]]*$/ { print "## " v; done = 1; next } { print }' "$CHANGELOG" > "$CHANGELOG.tmp"
  mv "$CHANGELOG.tmp" "$CHANGELOG"
fi
echo "$OLD_VERSION ($OLD_CODE) -> $VERSION ($VERSION_CODE)"
