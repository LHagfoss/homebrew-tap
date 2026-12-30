class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.73.0/rustcode-macos-aarch64.tar.gz"
    sha256 "b88d83d3b81072071ad5c2a8903bfb262a9fe1d5b0d8f207186b74ccf93692ae"
    depends_on arch: :arm64

    version "1.73.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
