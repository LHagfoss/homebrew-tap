class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.15/rustcode-macos-aarch64.tar.gz"
    sha256 "6c60ceeb6be4ab6f3d6ef0c88be8709da49bfb8ec60f42df936773a6e5dc73fd"
    depends_on arch: :arm64

    version "1.71.15"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
