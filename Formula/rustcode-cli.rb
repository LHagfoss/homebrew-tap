class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.22/rustcode-macos-aarch64.tar.gz"
    sha256 "3d862dfe66e152f29ba2d21f417ac9e0618e0d2afe0e1d244cec6f765f98cc56"
    depends_on arch: :arm64

    version "1.71.22"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
