class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.14/rc-macos-aarch64.tar.gz"
    sha256 "5ef25e038348c627d68fe8fa3bd6c95f12cc90150c4890da4df1634110da9f36"
    depends_on arch: :arm64

    version "1.71.14"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.14/rustcode-web.tar.gz"
        sha256 "778607d658241fed09cfdfd3f2398b61c99d4639ad9264a6e3652772d87807c0"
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
