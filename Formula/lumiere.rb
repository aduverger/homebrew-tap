class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.0/lumiere-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "e973f6a49499e0069bb33d1fa345c6b660be12985d7a5707a1f4f37139fdb6e6"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.0/lumiere-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b75f1d377cded90ea40a64ae0e656d3e0343ff35550a38b962dbe915c581600"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.0/lumiere-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bda5e7201bd4d48f82c4fcc1ddb921b756787f913fb31fdb7671bb6098a6e708"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.0/lumiere-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b72a8dbf43a92fbc84d8d512d362271ad392d33b3fe22511fce2367da11331d5"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
