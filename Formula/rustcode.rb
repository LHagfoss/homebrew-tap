class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.17/rc-macos-aarch64.tar.gz"
    sha256 "03ea9dadea619fe81a20ebc11a4cd8dcf181e71d5f9c57659d3679c35fc4c4f7"
    depends_on arch: :arm64

    version "1.71.17"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.17/rustcode-web.tar.gz"
        sha256 "ddccfe763fe7ef250a9ce2d314432bc3a5a7f690f90b3df1b9e021f9dffce81c"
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
