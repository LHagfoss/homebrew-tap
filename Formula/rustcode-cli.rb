class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.1/rustcode-macos-aarch64.tar.gz"
    sha256 "68b337bdc4c61ab613bd19c564ede767f7d4decfbdd03144839dc01af8a99d4e"
    depends_on arch: :arm64

    version "1.71.1"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
