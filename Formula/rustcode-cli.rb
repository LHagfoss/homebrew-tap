class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.75.0/rustcode-macos-aarch64.tar.gz"
    sha256 "5ee7980f249395bc339b3a19ed4dbcd20d90f099e19cf54324b1d039349b8b79"
    depends_on arch: :arm64

    version "1.75.0"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
