class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.20/rustcode-macos-aarch64.tar.gz"
    sha256 "2602aeeb9f51683b90c4a4e3006a529075d35cd50f04aee42f7b460502108440"
    depends_on arch: :arm64

    version "1.71.20"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
