class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.1/lumiere-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "6164a79c26f44408eabb032cfacfab4da679c9cf0f30b5789137d3c8b8f9479a"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.1/lumiere-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "13e8e84c31fd5da231ed5f3e40f20d606a10cb0b5b68c5139b709d7f40365722"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.1/lumiere-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee8c656c11434dd101af282f9e4eae354177a68d86b08750cef487afc5c14d48"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.1/lumiere-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a0efb96194d00600f975dcb834b9018fdfc20df329c566af17983639668a5e2"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
