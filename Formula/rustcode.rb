class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.58.0/rc-macos-aarch64.tar.gz"
    sha256 "037a20d368e32df520d56b08fb1a33eb2dd4dc7beaee5ccde01d63984d6db269"
    depends_on arch: :arm64

    version "1.58.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.58.0/rustcode-macos-aarch64.tar.gz"
        sha256 "5121fa5c7def524b2b1698d730ac9121c9572852e32e15dc6ce191bf78f2c8cc"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.58.0/rustcode-web.tar.gz"
        sha256 "2317d76af7993a033f6336ecd4d2167094400353346445b0aa9d214920029da9"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
