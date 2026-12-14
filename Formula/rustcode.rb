class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.6/rc-macos-aarch64.tar.gz"
    sha256 "f04d008b5bde02aed4e73d8feaae42f7f4fbe45dc9c808f33440cdcd23d571af"
    depends_on arch: :arm64

    version "1.71.6"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.6/rustcode-web.tar.gz"
        sha256 "49bf297d1adc8564d3e280d52abff94c69c88334ab72f3e82831697983ef1cf2"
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
