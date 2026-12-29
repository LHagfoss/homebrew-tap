class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.72.0/rustcode-macos-aarch64.tar.gz"
    sha256 "cd0b30109c1dde500368c6e4fd66c1913f849ea2e2c1e9e6e876882395d21485"
    depends_on arch: :arm64

    version "1.72.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
