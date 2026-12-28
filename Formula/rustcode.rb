class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.22/rc-macos-aarch64.tar.gz"
    sha256 "9d8d3965c3f08da1ca392b2d4328c6b161384ed50a488e778cf09a52575530d6"
    depends_on arch: :arm64

    version "1.71.22"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.22/rustcode-web.tar.gz"
        sha256 "7f2461d59041d630d4747a3c7f96958072dafd6b1b00402ff1872163ef14e655"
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
