class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.13/rc-macos-aarch64.tar.gz"
    sha256 "a9ee6305bcedf63bf3452943bf6f1c9603c74bafa3328fe3ddff19defd5f155c"
    depends_on arch: :arm64

    version "1.71.13"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.13/rustcode-web.tar.gz"
        sha256 "ad22b24a1cec3b6946c542298f9f16feab10ebb4453b56b420ddd473d4d78245"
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
