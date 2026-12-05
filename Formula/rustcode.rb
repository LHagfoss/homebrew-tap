class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.0/rc-macos-aarch64.tar.gz"
    sha256 "ec146cf40a6a9fffa20a55a3b3cb2918b62d49a42fcd62ac9322a0f6eaddfd4d"
    depends_on arch: :arm64

    version "1.64.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.0/rustcode-macos-aarch64.tar.gz"
        sha256 "ff442bf8289d20e65b3eb0485279cac5fee36da5bb00b537f089fc6c2adf1a6a"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.0/rustcode-web.tar.gz"
        sha256 "0b92af2acd4ec7e75645701c789ca9e07bd03c653f4ef004d4bf16f7046509a1"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
