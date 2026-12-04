class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.4/lumiere-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "cbbed4838b6b9f3d4b0a85a2d739b855c224121dfd91645a812efcbc77fd26e4"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.4/lumiere-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "71ce282025819bec1c8a08058c204c39564cff140991e0d2ea0c47ae3e7f1781"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.4/lumiere-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8b9fb7a81e39eef961a0634b1407c1e09c0fe2887a4799152dc4b822fa393be"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.4/lumiere-v0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7ce543880f3c16387fbc1d167083f6ac5229af2e63180c0ddfed4517e3d8baa"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
