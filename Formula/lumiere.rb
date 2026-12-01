class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.1/lumiere-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "c9189d5c7e04cc7065897eb77d285b90aa7819a57e4617cd4a1be2f48894637d"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.1/lumiere-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "a61844a2b56ad7ecce1573b612dec28d7de7b8cb6dac7f727adf7c832f0a7f07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.1/lumiere-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22587bcb768e58ed2f4e9c2d6ebd35dd9f3d412772f34cc782b999087caccd46"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.1/lumiere-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fea2491ac82c7d6181fca95ff462ffa1be492c5a5ef7a74ed1d3a3e09e09824"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
