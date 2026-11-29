class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.57.0/rc-macos-aarch64.tar.gz"
    sha256 "1a5e1c12131f82b79e0b537f770b236a2deacfecefed8b6bbd75549feb00d095"
    depends_on arch: :arm64

    version "1.57.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.57.0/rustcode-macos-aarch64.tar.gz"
        sha256 "9c460eab35923985ef65b386c1f8e97ee93baedc65e575f43db1a342372c85b8"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.57.0/rustcode-web.tar.gz"
        sha256 "825c8aaec271c95eef208de9ec181c7939f16e54719001d2fa35658de9f84b04"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
