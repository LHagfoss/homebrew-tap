class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.62.0/rc-macos-aarch64.tar.gz"
    sha256 "67de4edf3eddadffb0d2fe2c147999266044f628b54627c8f0361e4d9f6e32fd"
    depends_on arch: :arm64

    version "1.62.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.62.0/rustcode-macos-aarch64.tar.gz"
        sha256 "bbe5f8937f183160f36908cc35cc37bca5028f26de8c5c45b32d95ccb9c1ca2a"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.62.0/rustcode-web.tar.gz"
        sha256 "4af1cbc238d8ec27d90d757d1def413f4b40202d00118e28850b95d7cb8852a3"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
