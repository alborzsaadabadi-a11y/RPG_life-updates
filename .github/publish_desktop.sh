#!/usr/bin/env bash
# A computer's build, published (desktop.yml; 2026-12-20, "the link should
# include mac and windows"): its downloads to this repository's release
# named after the platform, then the build to update.json, which the app's
# pop-up and the friends' page read.
#
# Run from the workspace with PLATFORM, PY, STAMP, WANT, FILES (paths from
# the workspace) and GH_TOKEN set. Put here by tool/release/publish_update.py
# from the app's repository (tool/release/builds_repo/): change it there.
set -euo pipefail
cd builds
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
files=()
args=()
for f in $FILES; do
  files+=("../$f")
  args+=(--desktop-file "../$f")
done

# The release keeps the same links for every build. Its tag is put on a
# commit with no files, so it keeps no old build alive when main's history
# is replaced.
if gh release view "$PLATFORM" >/dev/null 2>&1; then
  gh release upload "$PLATFORM" "${files[@]}" --clobber
else
  tree=$(git hash-object -t tree -w /dev/null)
  empty=$(git commit-tree "$tree" -m "RPG Life's $PLATFORM downloads")
  git push origin "$empty:refs/tags/$PLATFORM"
  gh release create "$PLATFORM" "${files[@]}" --verify-tag --latest=false \
    --title "RPG Life for $PLATFORM" \
    --notes "The newest RPG Life for $PLATFORM. The page that says what to do with it: https://alborzsaadabadi-a11y.github.io/RPG_life-updates/"
fi

for try in 1 2 3; do
  $PY -I ../src/tool/release/publish_update.py --repo-dir . --from-workflow --desktop "$PLATFORM" \
    --desktop-stamp "$STAMP" --desktop-notes "$(sed -n 2p ios-build.txt)" "${args[@]}"
  if git push origin HEAD:main; then exit 0; fi
  # Another build was published meanwhile: start again from it.
  git fetch -q origin main
  git reset -q --hard origin/main
  if [ "$(sed -n 1p ios-build.txt | tr -cd '0-9a-f')" != "$WANT" ]; then
    echo "A newer commit is asked for now: its own run publishes it."
    exit 0
  fi
done
exit 1
