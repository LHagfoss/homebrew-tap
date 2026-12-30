class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.73.0/rc-macos-aarch64.tar.gz"
    sha256 "487c0c47797923ad45aa65dcbe081a641adfe55a547086f6f0953b0bddd1d831"
    depends_on arch: :arm64

    version "1.73.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.73.0/rustcode-web.tar.gz"
        sha256 "84749d7b37cd0c4e39b67677292ef1c7e3bf0fefef1e7e286540e49b7c2ec0cf"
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
