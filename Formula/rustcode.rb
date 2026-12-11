class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.0/rc-macos-aarch64.tar.gz"
    sha256 "0b2d27d3855db8e1116fe576acaf0bf92e0e1f43622003266441168af6f898e8"
    depends_on arch: :arm64

    version "1.71.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.0/rustcode-web.tar.gz"
        sha256 "c842535580d6b698d31ff5854623948a247363ab96b6b198f9b81a6df4697b45"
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
