class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.0/lumiere-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8484d3c3e089e3a207753de85440a0c5d69d525f4705e5da957f3135a2100b1"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.0/lumiere-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5600a24ae6f05fe37554d8cf8a55dbb358fa27127f840ef4589c659ec8044d03"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.0/lumiere-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a4968e68ba77a14b97f7b462e51e09fea15b33209566ba0d91ca6d8c3844cdb"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.0/lumiere-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81a020af572b4b49cd09a7e12db1ff8682b9e164e888ed5aa9d97045ec61186e"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
