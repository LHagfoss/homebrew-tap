class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.69.0/rc-macos-aarch64.tar.gz"
    sha256 "86669c128751ab88bb1f74c699f1b70d9e0978239b20c915da61b4f24b6369c2"
    depends_on arch: :arm64

    version "1.69.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.69.0/rustcode-macos-aarch64.tar.gz"
        sha256 "6829dc1f8657f64205fefc502f9a67259ad94dd8fbe1bde05dac6ef363a4e8fd"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.69.0/rustcode-web.tar.gz"
        sha256 "5828e6f5722cbbadcde568c7a12dcf8b84228056756418d25103217282dfdf40"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
