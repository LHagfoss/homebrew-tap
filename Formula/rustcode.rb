class Rustcode < Formula
    desc "RustCode orchestrator CLI (rc) and standalone terminal harness (rustcode)"
    homepage "https://rustcode.lhagfoss.com"
    url "https://github.com/lhagfoss/rustcode/releases/download/v1.68.0/rc-macos-aarch64.tar.gz"
    sha256 "c040f649f79f65067a1552daeea41e448b2e778581eca87268c3741602abbc03"
    depends_on arch: :arm64

    version "1.68.0"

    resource "harness" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.68.0/rustcode-macos-aarch64.tar.gz"
        sha256 "91b1dcb00875e17f1d77d267d42185674696f3c01a7492c2e894c0597ff7df80"
    end

    # The web app a hub serves, found by the engine in
    # share/rustcode/web beside its bin/.
    resource "web" do
        url "https://github.com/lhagfoss/rustcode/releases/download/v1.68.0/rustcode-web.tar.gz"
        sha256 "680ec61a5ca6e2d788c28f12a416d3ee0ef41c9eb74e27dc5f77817778b1f9af"
    end

    def install
        bin.install "rc-macos-aarch64" => "rc"
        resource("harness").stage do
            bin.install "rustcode-macos-aarch64" => "rustcode"
        end
        (pkgshare/"web").install resource("web")
    end
end
