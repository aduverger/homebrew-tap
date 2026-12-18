class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.2/lumiere-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "a1de67cdc4827e6443452e8e67e57702d1a111612ba83b56ed227c98d5f2f0cb"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.2/lumiere-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "0031a118a3936e245ef965664f7ac096270df9ad62777597a84ddda95a109b14"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.2/lumiere-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4f4348c552d10e993ae33e618eaa49a116b33a2bb8867b3bb21b5fce754234c"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.2/lumiere-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a50a180f61cb83bebbf0b6e208b7c08234d39a275d17a4290e87ffd4e3fb5ac0"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
