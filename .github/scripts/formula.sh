#!/bin/sh
# Prints Formula/concerto.rb for one build: formula.sh <version> <tarball url> <tarball sha256>
set -eu
version=$1 url=$2 sha256=$3
cat <<EOF
class Concerto < Formula
  desc "Version control for music projects, starting with Logic Pro"
  homepage "https://github.com/OfekBaroz/homebrew-concerto"
  url "$url"
  version "$version"
  sha256 "$sha256"

  depends_on :macos

  def install
    bin.install "concerto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concerto --version")
  end
end
EOF
