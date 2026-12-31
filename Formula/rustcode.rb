class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.75.0/rc-macos-aarch64.tar.gz"
    sha256 "9818179cf4c178df26e68b84a52ba1bbe78133ce0e49f631fe8d5030abf19c45"
    depends_on arch: :arm64

    version "1.75.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.75.0/rustcode-web.tar.gz"
        sha256 "2fefc5157ac1e75a9f9f3e15e6c300525161370157319692ae5cba13b6fa368f"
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
