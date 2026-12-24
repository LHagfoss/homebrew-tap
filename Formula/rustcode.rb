class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.19/rc-macos-aarch64.tar.gz"
    sha256 "c9cefeb0226174faddb688de648993b6ddc458f7d02234c2f58ba772d812abbe"
    depends_on arch: :arm64

    version "1.71.19"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.19/rustcode-web.tar.gz"
        sha256 "3ddd30907c999cd03bdc722a8b69f2b676e95e9ca49358f9197e2bc10a41874d"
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
