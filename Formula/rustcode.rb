class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.9/rc-macos-aarch64.tar.gz"
    sha256 "43b60986c4d84ea9debe6946374bbd0348892a9bc0375e3c613e36d8ffa8616d"
    depends_on arch: :arm64

    version "1.71.9"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.9/rustcode-web.tar.gz"
        sha256 "4b03bb07b215e826787771ec64b22fbea01523c21eb01998c137658ae86550ad"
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
