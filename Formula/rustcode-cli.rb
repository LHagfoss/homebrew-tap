class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.24/rustcode-macos-aarch64.tar.gz"
    sha256 "cb32a692e9417b0861549ed7e4de9ca27124552a6cf8aa82029b8668db3e55ff"
    depends_on arch: :arm64

    version "1.71.24"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
