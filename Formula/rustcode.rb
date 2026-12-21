class Rustcode < Formula
    desc "rc, the command line of the RustCode app"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.16/rc-macos-aarch64.tar.gz"
    sha256 "ab7372a3dfbe968ffdf17ed7bf27fa358ab2b918b2c62f3f40aaa0ad56d39c6a"
    depends_on arch: :arm64

    version "1.71.16"

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.71.16/rustcode-web.tar.gz"
        sha256 "51c1799c0df64a5c243c8daa43241ee86c692bb595075c3533e2abc238d90110"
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
