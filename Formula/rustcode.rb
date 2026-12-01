class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.59.0/rc-macos-aarch64.tar.gz"
    sha256 "cd54219f1063eddad67b515fdb0faefde00ad1a4d5ffc6d79e308a396148b0a8"
    depends_on arch: :arm64

    version "1.59.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.59.0/rustcode-macos-aarch64.tar.gz"
        sha256 "95da135fc9bc1ba96bd8eda2e1b94b850f44ecbcf5d0defdc6a7e4ded6e446b0"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.59.0/rustcode-web.tar.gz"
        sha256 "f784f3a010de5213e9b1763fdc8c7bf5a240404bf212a24b7cd5c4a50d824196"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
