class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.3/rc-macos-aarch64.tar.gz"
    sha256 "574a42b3244dd0e0075e26831b65b176547ae78a531011054c2e760b8c4763d9"
    depends_on arch: :arm64

    version "1.71.3"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.3/rustcode-web.tar.gz"
        sha256 "87d49770898aadcfcdfbe4a921b6b0602d87f21e5c1a93232ac20042bccbc350"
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
