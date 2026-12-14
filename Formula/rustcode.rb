class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.5/rc-macos-aarch64.tar.gz"
    sha256 "23164935319807c63d7a91d83f6e8b240d577e3ac105a52b64b1cf65f1579c06"
    depends_on arch: :arm64

    version "1.71.5"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.5/rustcode-web.tar.gz"
        sha256 "e8478948cf74963dd3c8d39d6723c1b6315dff7c5842888e97feae6b66e07645"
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
