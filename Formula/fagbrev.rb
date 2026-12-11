class Fagbrev < Formula
  desc "Read and write your Fagbrev.io apprenticeship from the terminal"
  homepage "https://github.com/LHagfoss/fagbrev-cli"
  version "0.2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.2.0/fagbrev-macos-aarch64.tar.gz"
      sha256 "afbba58d2bccf97fdd5324537bd75797226d8dcd3fba42e4bc64ed68dc2195c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.2.0/fagbrev-linux-aarch64.tar.gz"
      sha256 "5c89fc11f8dfa6bb23de752ede6c5b0e6715f927ad97fa909d33d77fa1391c8e"
    end
    on_intel do
      url "https://github.com/LHagfoss/fagbrev-cli/releases/download/v0.2.0/fagbrev-linux-x86_64.tar.gz"
      sha256 "b3d1fac9a4b06c60c1c9c958a1f1c0688151ace3ae0807abc0eedcf0260f6a0f"
    end
  end

  def install
    bin.install "fagbrev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fagbrev --version")
  end
end
