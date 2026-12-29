class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.72.0/rc-macos-aarch64.tar.gz"
    sha256 "a0eeabc5a8fdde1c4247ba69ac85977b2ea4d24b861bbdd31afd568b7cb5856f"
    depends_on arch: :arm64

    version "1.72.0"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.72.0/rustcode-web.tar.gz"
        sha256 "f149a6d14f6f1ad36969f1b0833b2fa9710254d0d554b519369b9b480130aa30"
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
