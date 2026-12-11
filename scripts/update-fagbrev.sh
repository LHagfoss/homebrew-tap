#!/usr/bin/env bash
# Write Formula/fagbrev.rb for the latest fagbrev-cli release.
set -euo pipefail
cd "$(dirname "$0")/.."
tag=$(gh release view --repo LHagfoss/fagbrev-cli --json tagName --jq .tagName)
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
base=https://github.com/LHagfoss/fagbrev-cli/releases/download/$tag
sums=$(curl -fsSL "$base/SHA256SUMS")
sha() {
  awk -v name="fagbrev-$1.tar.gz" '$2 == name { print $1; n++ } END { exit n != 1 }' <<< "$sums"
}
mac=$(sha macos-aarch64)
arm=$(sha linux-aarch64)
intel=$(sha linux-x86_64)
cat > Formula/fagbrev.rb <<RUBY
class Fagbrev < Formula
  desc "Read and write your Fagbrev.io apprenticeship from the terminal"
  homepage "https://github.com/LHagfoss/fagbrev-cli"
  version "${tag#v}"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "$base/fagbrev-macos-aarch64.tar.gz"
      sha256 "$mac"
    end
  end

  on_linux do
    on_arm do
      url "$base/fagbrev-linux-aarch64.tar.gz"
      sha256 "$arm"
    end
    on_intel do
      url "$base/fagbrev-linux-x86_64.tar.gz"
      sha256 "$intel"
    end
  end

  def install
    bin.install "fagbrev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fagbrev --version")
  end
end
RUBY
echo "fagbrev ${tag#v}"
