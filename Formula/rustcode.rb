class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.0/rc-macos-aarch64.tar.gz"
    sha256 "d72ed658de6e4b7f7a62caefd720ef16434143a9d4c398b6a5b74c0b2a939b60"
    depends_on arch: :arm64

    version "1.63.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.0/rustcode-macos-aarch64.tar.gz"
        sha256 "da7a6e90f1e16be9b567d7761274cd21ca98ba5929d85c43f7b4451961f71ae0"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.0/rustcode-web.tar.gz"
        sha256 "0706c329d59e7e8ae446123f32d91e5ce7de439daed7d3ed4f23073cd36aacd8"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
