class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.12/rc-macos-aarch64.tar.gz"
    sha256 "96b8a1e6bf448317f49f18533c79a29ea1a1427b60aa1c9d5e564f9cf045b3fc"
    depends_on arch: :arm64

    version "1.71.12"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.12/rustcode-web.tar.gz"
        sha256 "0f3f2049bc2ab93b18c59b8bbb9fa1951efeadec016916ce504cfdf030068f34"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        (pkgshare/"web").install resource("web")
    end

    def caveats
        <<~CAVEATS
            This formula installs rc, the command line of the RustCode app.
            The standalone rustcode terminal harness is its own formula:
              brew install lhagfoss/tap/rustcode-cli
        CAVEATS
    end
end
