class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.0/rustcode-macos-aarch64.tar.gz"
    sha256 "59290e4f008a6c5050e5cf88e4f2356254c2f0dabe57cde483ded275009e2ee9"
    depends_on arch: :arm64

    version "1.71.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
