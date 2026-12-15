class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.8/rustcode-macos-aarch64.tar.gz"
    sha256 "93e88ffe6338126ad9c3733260ce097824df84c787c46d08c430666ceb2049cb"
    depends_on arch: :arm64

    version "1.71.8"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
