class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.2/lumiere-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "1eb59af463dbdc8b174b0c1d8c8897bbf262930bf16c1019e8b99b900c7d6311"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.2/lumiere-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "bbaf7ebfab98d5cb4f839b0195520055b4b64a776e70521a97fef78b10715a66"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.2/lumiere-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac495214ede61cb1ab7fcf58f273e7b778637475559c2d313cddd856e1db91c4"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.2/lumiere-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be415935530a44b207ab0c568be94b1d5ac7323b8596d7a07f5a1b6e2999cdeb"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
