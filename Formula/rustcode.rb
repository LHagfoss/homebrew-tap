class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.11/rc-macos-aarch64.tar.gz"
    sha256 "e00cf910afa2a954e9a413c119094ee4524d5e5f63ececbc0d84ef7808fffa5f"
    depends_on arch: :arm64

    version "1.71.11"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.11/rustcode-web.tar.gz"
        sha256 "c814082250891c45a87943e47782e291e5e5a44a578151d80d68c06a588b64b6"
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
