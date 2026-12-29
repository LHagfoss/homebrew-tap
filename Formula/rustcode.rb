class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.23/rc-macos-aarch64.tar.gz"
    sha256 "7104cb8a526e0e68f60f2bff1d6948775ca544bdd6a28612f083b7399c830df7"
    depends_on arch: :arm64

    version "1.71.23"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.23/rustcode-web.tar.gz"
        sha256 "0a1e43b77a8603d7835f1e1c3a0b6cf658465cad823f7bcd9ef70467086f2634"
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
