class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.17/rustcode-macos-aarch64.tar.gz"
    sha256 "cd6cd80f5a863e392bcc20cd16f36b18ebbd690eb1520a41629714f34b8d7b90"
    depends_on arch: :arm64

    version "1.71.17"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
