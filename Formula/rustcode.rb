class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.2/rc-macos-aarch64.tar.gz"
    sha256 "ffa41ffdc54ab3ff290826ca795d21bdc34f0f9b84189c861b682082c70967c8"
    depends_on arch: :arm64

    version "1.71.2"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.2/rustcode-web.tar.gz"
        sha256 "cff2e04bd1107d68efdb2d39b3e23da5d95217441aecc6aa3f82590472978678"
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
