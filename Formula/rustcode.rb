class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.60.0/rc-macos-aarch64.tar.gz"
    sha256 "2694a94848393bd0bc45c7b9e3c9b4d3a20e629f9b8ac243b49e64cc2d7d906b"
    depends_on arch: :arm64

    version "1.60.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.60.0/rustcode-macos-aarch64.tar.gz"
        sha256 "7f9a71eb03609e62161a984db71f00480f81f63ed38dd3c174e74939abbca453"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.60.0/rustcode-web.tar.gz"
        sha256 "52bcbd38733ac7a5b8d1a82e5173e9cdc092fb89a1610e29c97a87a4dc0505c4"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
