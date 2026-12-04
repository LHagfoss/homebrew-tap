class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.1/rc-macos-aarch64.tar.gz"
    sha256 "f147ecbb1dd53cf3ce758538a404fedb992f00972ea8b91480789ba89b40a6b9"
    depends_on arch: :arm64

    version "1.63.1"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.1/rustcode-macos-aarch64.tar.gz"
        sha256 "38477428e68a466b7ecfcde1e3cc055e4f5b659c1b4155a8750e99aa233d94fa"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.63.1/rustcode-web.tar.gz"
        sha256 "b6d752764406aa372be47cc857b24547ec42a9d5771ff17afa4d9409020123e0"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
