class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.10/rc-macos-aarch64.tar.gz"
    sha256 "64cdb9feaa64a2943a333ccfafdef97ba6ab9f8d823e453aa8e801df2050b752"
    depends_on arch: :arm64

    version "1.71.10"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.10/rustcode-web.tar.gz"
        sha256 "bf243f197b7874166b06ed33e4f7a86ef184072e4b79a63b19c8d6650307c2cf"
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
