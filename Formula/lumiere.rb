class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.2/lumiere-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "c9edb39e7595a4c0e25ead5dac1f25f03bc6c29fb13e74daa365fe284f4e6fd5"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.2/lumiere-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "359af4c350cf285f2f096d16397964c27bdf52af3e32f1f7adf85e1abe2492b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.2/lumiere-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "758dbf8a67c6d9bf8f579f81686ad4c930b04769d181ea773270243938ad84e3"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.2/lumiere-v0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "615dd0140197f76caa7d50af11990ef79f31b99a7ab49146994326d3761b9189"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
