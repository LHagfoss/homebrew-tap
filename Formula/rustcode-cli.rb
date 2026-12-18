class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.11/rustcode-macos-aarch64.tar.gz"
    sha256 "e04184de1e2001ad81a9a43f225955d371ddc26038bc1035fb6215ea2a544f89"
    depends_on arch: :arm64

    version "1.71.11"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
