class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.70.0/rc-macos-aarch64.tar.gz"
    sha256 "209301099bad3751013ecf773040e7b56eba70ad37fd48615bc0e0a14131bd8e"
    depends_on arch: :arm64

    version "1.70.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.70.0/rustcode-macos-aarch64.tar.gz"
        sha256 "de6498660428ec399e58bba2d4688d0f71229f67fceb21913b4c8cacf2ac4740"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.70.0/rustcode-web.tar.gz"
        sha256 "f27d42cc461fb22c1d618c88db5cd6e44bf42bab7f257c92a7bd656b97b21ac2"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
