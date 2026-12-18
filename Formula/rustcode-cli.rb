class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.13/rustcode-macos-aarch64.tar.gz"
    sha256 "28af26b5c481d994d6b53e6c9ad601d71044429642172e3e12a794f92839e181"
    depends_on arch: :arm64

    version "1.71.13"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
