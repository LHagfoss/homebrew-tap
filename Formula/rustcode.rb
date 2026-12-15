class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.8/rc-macos-aarch64.tar.gz"
    sha256 "f772e6c9698b52e63e649bcac229c6ee3918a293df4495728bab0682505f5b64"
    depends_on arch: :arm64

    version "1.71.8"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.8/rustcode-web.tar.gz"
        sha256 "1c4c6a0332b59b5176a938c61a86be3aec92f69ef2a457aa6bd43bb885487809"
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
