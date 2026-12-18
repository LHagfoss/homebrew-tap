class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.10/rustcode-macos-aarch64.tar.gz"
    sha256 "09f53ae2d320fb5212b4c5a8b758a388423adec2ffa1b9d937a803669bf656d8"
    depends_on arch: :arm64

    version "1.71.10"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
