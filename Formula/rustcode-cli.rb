class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.16/rustcode-macos-aarch64.tar.gz"
    sha256 "9bfc4dedb98dfe03e06797280b5430de97f746ef53ac2a5ed464949d4062d44c"
    depends_on arch: :arm64

    version "1.71.16"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
