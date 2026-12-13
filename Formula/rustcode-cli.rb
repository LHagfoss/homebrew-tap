class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.3/rustcode-macos-aarch64.tar.gz"
    sha256 "b9f7a12079cd52a307ca77b0ee7bd88a383420ff6beef91a9aa17ebd7eef42c7"
    depends_on arch: :arm64

    version "1.71.3"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
