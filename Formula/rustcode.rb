class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.65.0/rc-macos-aarch64.tar.gz"
    sha256 "c3dd2bc801ce8e4da2914b160652e993ca8eae33887b1cd82da6a1b5b8a7853b"
    depends_on arch: :arm64

    version "1.65.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.65.0/rustcode-macos-aarch64.tar.gz"
        sha256 "9dc4a2b140298950f13d3f95cf68fba993a44fd5caee5c5e98c07f5fb53051c0"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.65.0/rustcode-web.tar.gz"
        sha256 "05b3785bfe74de4797f89b8e85904213c03ae6193d38f627d60d9d7624183487"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
