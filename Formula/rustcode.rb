class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.76.0/rc-macos-aarch64.tar.gz"
    sha256 "f54fb90edf329f94bf5446050237e834ca1accbccfefc2902268e1c2c21ec24f"
    depends_on arch: :arm64

    version "1.76.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.76.0/rustcode-web.tar.gz"
        sha256 "4c97c4b9dadb49f70f6cc83aacedaa1327171e059a4fb767ebc695ac2ffd1827"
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
