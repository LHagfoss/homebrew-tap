class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.74.0/rc-macos-aarch64.tar.gz"
    sha256 "c37c49301768797fc6fa322d7b54514014da04051640e7460be3dd026052abdd"
    depends_on arch: :arm64

    version "1.74.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.74.0/rustcode-web.tar.gz"
        sha256 "3b7aef546660e36c4fe8e79f38925a9ccf6cf79d8d70e88b1d0f7a081512c7d7"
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
