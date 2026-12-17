class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.9/rustcode-macos-aarch64.tar.gz"
    sha256 "7f82e529c6727b556e4cb4e52e00a059265c7bb87c8d549dce513aeb7191e595"
    depends_on arch: :arm64

    version "1.71.9"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
