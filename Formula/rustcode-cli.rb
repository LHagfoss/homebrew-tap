class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.4/rustcode-macos-aarch64.tar.gz"
    sha256 "f1ffcddc0a4e3585f4ad807db8317f5f0b6ca7547b60a1f7427d2345ff8d5506"
    depends_on arch: :arm64

    version "1.71.4"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
