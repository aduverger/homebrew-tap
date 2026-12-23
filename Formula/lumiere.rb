class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.10"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.10/lumiere-v0.4.10-x86_64-apple-darwin.tar.gz"
      sha256 "2997ca858362618f747a5d864c0b0c5ceb51005fa5213484791c57fde86c3c37"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.10/lumiere-v0.4.10-aarch64-apple-darwin.tar.gz"
      sha256 "813b1be71eaf6764dd5a7eea63c844f8d4c47565f4be51726f2daae5c8264ed0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.10/lumiere-v0.4.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f692b2fed57e571528734d5be613542a5be11a460169fd9d4aaf24f5c596f2b"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.10/lumiere-v0.4.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d545f015bf1d0a628d2edd746ba18acdc482cc764a16cfd7a6bc6e4db3d39e4"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
