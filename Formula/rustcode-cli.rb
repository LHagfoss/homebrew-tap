class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.74.0/rustcode-macos-aarch64.tar.gz"
    sha256 "1a0cf809818453a18430e460b3bd7d03e75b10a6d91cf87e5ee131652cdc0b63"
    depends_on arch: :arm64

    version "1.74.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
