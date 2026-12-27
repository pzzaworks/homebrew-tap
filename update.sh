#!/bin/sh
# Writes the formula or cask of one project from the checksums of its release.
# Usage: ./update.sh <project> <version>
set -eu
tool=$1 version=$2

if [ "$tool" = pzzacode ]; then
  sum=$(gh api "repos/pzzaworks/pzza-code/releases/tags/v$version" --jq ".assets[] | select(.name == \"PzzaCode_${version}_aarch64.dmg\") | .digest" | sed 's/^sha256://')
  printf '%s\n' "$sum" | grep -qxE '[0-9a-f]{64}' || { echo "no checksum for PzzaCode $version" >&2; exit 1; }
  sed -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" Casks/pzzacode.rb > Casks/pzzacode.rb.new
  mv Casks/pzzacode.rb.new Casks/pzzacode.rb
  exit
fi

repo="https://github.com/pzzaworks/$tool"
# A file can take a moment to show up after its release.
sums=$(curl -fsSL --retry 4 --retry-delay 5 --retry-all-errors "$repo/releases/download/v$version/SHA256SUMS")
about=$(curl -fsSL "https://raw.githubusercontent.com/pzzaworks/$tool/v$version/crates/$tool/Cargo.toml" | sed -n 's/^description = "\(.*\)"$/\1/p' | sed -e 's/\.$//' -e 's/[:,] .*//')
[ -n "$about" ] || { echo "no description for $tool $version" >&2; exit 1; }
class=$(printf '%s' "$tool" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }')
build() {
  sum=$(printf '%s\n' "$sums" | awk -v file="$tool-$1.gz" '$2 == file { print $1 }')
  [ -n "$sum" ] || { echo "no checksum for $1" >&2; exit 1; }
  printf '      url "%s/releases/download/v%s/%s-%s.gz"\n      sha256 "%s"\n' "$repo" "$version" "$tool" "$1" "$sum"
}
{
  cat <<EOF
class $class < Formula
  desc "$about"
  homepage "https://$tool.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
$(build aarch64-apple-darwin)
    end
  end

  on_linux do
    on_arm do
$(build aarch64-unknown-linux-gnu)
    end
    on_intel do
$(build x86_64-unknown-linux-gnu)
    end
  end

  def install
    bin.install Dir["$tool-*"].first => "$tool"
  end

  def caveats
    <<~EOS
      Set it up for the coding agents on this machine, once:
        $tool init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/$tool --version")
  end
end
EOF
} > "Formula/$tool.rb.new"
mv "Formula/$tool.rb.new" "Formula/$tool.rb"
