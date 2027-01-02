class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.76.0/rustcode-macos-aarch64.tar.gz"
    sha256 "a784e73e810cfb9218b84ed6033676b73bcadc07d6d3524568e026dad58faa44"
    depends_on arch: :arm64

    version "1.76.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
