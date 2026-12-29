class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.23/rustcode-macos-aarch64.tar.gz"
    sha256 "857516c49d46a5ec6b51ca1c67394422707de137a95aaeab81752de931e086d8"
    depends_on arch: :arm64

    version "1.71.23"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
