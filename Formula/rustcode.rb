class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.1/rc-macos-aarch64.tar.gz"
    sha256 "819994aa8ed4b37ff48e16e6f9049c21b17ecad8d531cc67a4ad12b1f69bc989"
    depends_on arch: :arm64

    version "1.71.1"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.1/rustcode-web.tar.gz"
        sha256 "5f1b38f82d01ac94ccf6727654a60b0f1cdb6152dd5032695161982acafcc1ab"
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
