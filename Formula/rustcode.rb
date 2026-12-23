class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.18/rc-macos-aarch64.tar.gz"
    sha256 "1eee4c17602d546fdc15d65fd833dd0de21c283b9533cdb3995aaaf7578fc5f4"
    depends_on arch: :arm64

    version "1.71.18"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.18/rustcode-web.tar.gz"
        sha256 "8b1071a7745020bae146b9136bfc2654c156f78d03eb540c5ffd08df6caadc12"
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
