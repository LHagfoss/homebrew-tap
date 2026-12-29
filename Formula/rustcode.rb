class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.24/rc-macos-aarch64.tar.gz"
    sha256 "2d0d8e3320447c4e1e3df6cc11422ff489246d87b5ebb2ad38c41d252899b6b1"
    depends_on arch: :arm64

    version "1.71.24"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.24/rustcode-web.tar.gz"
        sha256 "3db7d949bd6e3ad8ce880601c0338619a50596f064fa0565a650a00cf88cae0a"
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
