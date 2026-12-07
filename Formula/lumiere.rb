class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.5/lumiere-v0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "a73de999224ac5398752361f3df0735c9390d629073a22a47f4f29c344cc9a63"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.5/lumiere-v0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "02e7f717f6c5b6eb96558d321b3d04e8df8f5e5d520ca5046a70d4325ca0d767"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.5/lumiere-v0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b02ec51589ed36a79a7b4f16be483b02518a946ecfd1c6fc46546961d67219fe"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.5/lumiere-v0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e8b01053881641022d3552aea84a6078ddd2884eb66ef44c4497be99aee4075"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
