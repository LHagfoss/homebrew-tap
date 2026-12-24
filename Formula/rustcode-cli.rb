class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.19/rustcode-macos-aarch64.tar.gz"
    sha256 "7edd365d68d4d0705422b49c04f08e7185eedafbd53c505b8b45b3ae4d6ce1bd"
    depends_on arch: :arm64

    version "1.71.19"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
