#!/bin/sh
# Regenerates the extensionless mirrors used by GitHub Pages so that
# https://usesafetap.com/privacy, /terms and /support load directly.
# Run from anywhere after editing privacy.html, terms.html or support.html.
set -eu
cd "$(dirname "$0")"

for page in privacy terms support security; do
  mkdir -p "$page"
  sed \
    -e 's#href="styles.css"#href="../styles.css"#g' \
    -e 's#="assets/#="../assets/#g' \
    -e 's#href="index.html#href="../index.html#g' \
    -e 's#href="privacy.html#href="../privacy.html#g' \
    -e 's#href="terms.html#href="../terms.html#g' \
    -e 's#href="support.html#href="../support.html#g' \
    -e 's#href="security.html#href="../security.html#g' \
    "$page.html" > "$page/index.html"
  echo "wrote $page/index.html"
done
