#!/usr/bin/env bash
# Cloudflare Pages build. Dashboard settings: build command "bash build.sh", output directory "public".
# Installs pinned Hugo + Dart Sass (verified by sha256) so versions live in the repo, not in the dashboard.
set -euo pipefail

HUGO_VERSION=0.170.0   # >= 0.156 (hugo.Data); tested locally with this version
HUGO_SHA256=0930754ec22ad2dd1a252f8c31a5e57faccc9d15f1c3d381ddafcb96eeb8aef0  # from hugo_0.170.0_checksums.txt
DART_SASS_VERSION=1.109.0
DART_SASS_SHA256=0dfa237edc701f59aaaf2799a649ae7cf8f216b05b15fd52dc980fd2ab2910e8  # Dart Sass publishes no checksums; hashed from the release tarball

tools="$HOME/.local/build-tools"
mkdir -p "$tools"
cd "$tools"

fetch() { # url sha256 file
  curl -fsSL -o "$3" "$1"
  echo "$2  $3" | sha256sum -c -
  tar -xzf "$3"
}
fetch "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz" "$HUGO_SHA256" hugo.tar.gz
fetch "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" "$DART_SASS_SHA256" dart-sass.tar.gz
export PATH="$tools:$tools/dart-sass:$PATH"
cd - >/dev/null

git submodule update --init --recursive
hugo version
sass --version
hugo --gc
