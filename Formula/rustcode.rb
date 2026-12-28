class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.21/rc-macos-aarch64.tar.gz"
    sha256 "63187a1a6b2386b306f6b0681edff586eff9f78932e9e2cf690c908b283199ec"
    depends_on arch: :arm64

    version "1.71.21"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.21/rustcode-web.tar.gz"
        sha256 "65caf765fbb30132143d865ecb062a533dfebbcea7617003b8a877fb6f65a38d"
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
