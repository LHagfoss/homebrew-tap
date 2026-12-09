class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.66.0/rc-macos-aarch64.tar.gz"
    sha256 "387465a26d59d5df59959fac18ba9aeecf8f9830fa638b822c496e4e8ddcdcbd"
    depends_on arch: :arm64

    version "1.66.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.66.0/rustcode-macos-aarch64.tar.gz"
        sha256 "798bcb518bf1c2b642859a16edd304cccec325b1161cc06e6f3649e7aff037d9"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.66.0/rustcode-web.tar.gz"
        sha256 "d66a78e882846c5a735110ecf8028c44fee4e5ef5f5ba077bb657d98629c182d"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
