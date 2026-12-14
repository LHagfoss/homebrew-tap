class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.5/rustcode-macos-aarch64.tar.gz"
    sha256 "e3cd28ef0a002e3d1debb1f449af31ff4d703aeddc2e65b698eab6ae489d077c"
    depends_on arch: :arm64

    version "1.71.5"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
