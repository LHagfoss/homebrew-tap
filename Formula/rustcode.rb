class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.67.0/rc-macos-aarch64.tar.gz"
    sha256 "4a5bd7377ee5422f9a9126621dadbc5ad2806d6690f2e8043384f7c5033c2e7b"
    depends_on arch: :arm64

    version "1.67.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.67.0/rustcode-macos-aarch64.tar.gz"
        sha256 "9eee7430d7a7f5efb5d6080ab296d6ff90db4b3bc316a01b742717c0acad5c1e"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.67.0/rustcode-web.tar.gz"
        sha256 "97b55c25406fee065425e97226381c4d168af5af9c39738988796bbce443409b"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
