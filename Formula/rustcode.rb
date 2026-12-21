class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.15/rc-macos-aarch64.tar.gz"
    sha256 "2ebf70b96980780678257279c486e809ea2929b2b4a68da217605cb8558dea50"
    depends_on arch: :arm64

    version "1.71.15"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.15/rustcode-web.tar.gz"
        sha256 "72cd2211c20d7e6a4d75092632a133c3ee7d781ff16fd8409cf90e702ceeb5f4"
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
