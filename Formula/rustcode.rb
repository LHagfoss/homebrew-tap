class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.1/rc-macos-aarch64.tar.gz"
    sha256 "0eba825de4563ba6a3ba194e76ee84f2c8d86e650a78260f9785f71afe7753a2"
    depends_on arch: :arm64

    version "1.64.1"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.1/rustcode-macos-aarch64.tar.gz"
        sha256 "88269c8379214d54d92ac4349a7850c03becc54b2612ecb457930809fda087a4"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.64.1/rustcode-web.tar.gz"
        sha256 "f8e4c180c69858b7a80e116544fe4502a377ff4cb8f424e6b50dc210f0d7ba1c"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
