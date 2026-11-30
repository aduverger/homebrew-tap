class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.2/lumiere-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "8c4722711155e4066c2bd3a288c0ab749df868964fa06925e694e9fb7079b164"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.2/lumiere-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "6e6f4d0130073acd904bcec3a0f17a0a3c0ed8c9705a7f44df29202fc06e4829"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.2/lumiere-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6be757dbf8bb5047d46727d691c2d3485d14da8614e5f2503af038a1b73bda2"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.2/lumiere-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73079404dee73cd0a5007fcfe160b93940951ac2ae48f9b6bade79df8796c73d"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
