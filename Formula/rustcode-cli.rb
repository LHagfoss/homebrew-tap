class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.2/rustcode-macos-aarch64.tar.gz"
    sha256 "1bc940116e39bb99c78f22066887f961c1bc82fbd41a51678aba19a914911433"
    depends_on arch: :arm64

    version "1.71.2"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
