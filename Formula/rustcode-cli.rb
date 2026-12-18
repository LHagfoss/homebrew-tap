class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.12/rustcode-macos-aarch64.tar.gz"
    sha256 "2d4528c63c0a85c6efe93c944d67a6772e2860ed967b3600242de82416711a6c"
    depends_on arch: :arm64

    version "1.71.12"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
