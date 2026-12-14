class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.6/rustcode-macos-aarch64.tar.gz"
    sha256 "e9be20b549488d24a38bb8697aadf0b1599fd7d2266f6d1c44f85f88dc028666"
    depends_on arch: :arm64

    version "1.71.6"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
