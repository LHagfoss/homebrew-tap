class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.21/rustcode-macos-aarch64.tar.gz"
    sha256 "57031e7b2722d3ea9868460ff41d9bd15d0e14a1ea87a14630bcfd10abd2d623"
    depends_on arch: :arm64

    version "1.71.21"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
