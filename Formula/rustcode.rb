class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.4/rc-macos-aarch64.tar.gz"
    sha256 "29696aba973eddc56c02ab1cfc9ace379ba927653c4cde8a6bb8c6c193447568"
    depends_on arch: :arm64

    version "1.71.4"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.4/rustcode-web.tar.gz"
        sha256 "43826f9f09c845aba83f54f3d7ffa3fe2ce064ae4c042c001aa917bc35c383eb"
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
