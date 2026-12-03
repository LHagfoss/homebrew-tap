class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.61.0/rc-macos-aarch64.tar.gz"
    sha256 "3feb8a260e71b31e968f79c048ef46154ee9f7900490c3aef7220011a03e4c2e"
    depends_on arch: :arm64

    version "1.61.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.61.0/rustcode-macos-aarch64.tar.gz"
        sha256 "fda451e09d17eacf01edea6dfa062d592767b801a8910a7a32cbbf86a4904de8"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.61.0/rustcode-web.tar.gz"
        sha256 "0184924f2b9d1e19db14cc49eca16149ac1dc921569cd8711524654b91ed42d5"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
