class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.14/rustcode-macos-aarch64.tar.gz"
    sha256 "4995211ba12ab480e34f3f5f977e60b96a4df891555104cbb45473d9fc61508c"
    depends_on arch: :arm64

    version "1.71.14"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
