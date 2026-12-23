class RustcodeCli < Formula
    desc "Standalone terminal coding agent (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.18/rustcode-macos-aarch64.tar.gz"
    sha256 "93bd92daed563e79ffed2a236e727b65482f7791b5e825a4ed0850f247c0054e"
    depends_on arch: :arm64

    version "1.71.18"

    def install
        bin.install "rustcode-macos-aarch64" => "rustcode"
    end
end
