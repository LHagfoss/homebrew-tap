class Fagbrev < Formula
  desc "Read and write your Fagbrev.io apprenticeship from the terminal"
  homepage "https://github.com/LHagfoss/fagbrev-cli"
  version "0.3.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.3.0/fagbrev-macos-aarch64.tar.gz"
      sha256 "8150910e88dd11bc8ed2f03a24e1ca9edc7f9c0ceb48710ac7d9005f05c62b03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.3.0/fagbrev-linux-aarch64.tar.gz"
      sha256 "f44ef6b2fff61459708d64b90f9c29c8341f54f6757dc50966d4a43c0504a47e"
    end
    on_intel do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.3.0/fagbrev-linux-x86_64.tar.gz"
      sha256 "adeebcd62d88f6ff999be71f760adcdfe08624e3566a6a7b41a1534d2052732d"
    end
  end

  def install
    bin.install "fagbrev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fagbrev --version")
  end
end
