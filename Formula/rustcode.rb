class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.7/rc-macos-aarch64.tar.gz"
    sha256 "f0fe8d105f20d6c9b185e3432846e4090ff6adc155d855eae0269653db07fcff"
    depends_on arch: :arm64

    version "1.71.7"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.7/rustcode-web.tar.gz"
        sha256 "d9b2022f106de14110df95b4a7ab741ad32225d631dfb6b96ac3b2a2ce27372f"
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
