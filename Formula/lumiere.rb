class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.3/lumiere-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "fac9411c691723fd9820f3c2e9a89c74c2b67a444c525ffc7ec5a9e429938db8"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.3/lumiere-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "50be83238f40ca3d93ee8260f87d4e2274fa14415c8dcbb074c04686dcd167be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.3/lumiere-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49d161079b1919ad06d3329867ab9e576e9222cf3bb08b5e2e545d3d3ce1f395"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.3/lumiere-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf93989c7030a9e8732708bc85be0fae868258f229d8482bb148cf014092f041"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
