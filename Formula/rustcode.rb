class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.20/rc-macos-aarch64.tar.gz"
    sha256 "3409cecadc8bec9cb6120728cf0deb6eca6f8fbb3a6acc2e70fb40b036741c4b"
    depends_on arch: :arm64

    version "1.71.20"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.20/rustcode-web.tar.gz"
        sha256 "97c90a674aaeaa66cd2be5391eea5993259378de371bd59a1f0373bf86b55b1f"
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
