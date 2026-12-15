class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.7/rustcode-macos-aarch64.tar.gz"
    sha256 "a27ea83ceb56c4622750e02d00e2b6e12bbaf0c501c2970d41e66f7a305486c5"
    depends_on arch: :arm64

    version "1.71.7"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
