class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.0/lumiere-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "3eb08e8122b1db75d1335f4e89dcd7106f4a8150dbe96bf2ffdb980f7e0760e0"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.0/lumiere-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5850c75aa119bec2a541c13e6510fbbd03c7a7d0825de3089a5cad31c093296"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.0/lumiere-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57f9f3e760ceceb2e1e9ccd3450d9cd06b728889dc1b9a6b929bdf3463dfdbf5"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.0/lumiere-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e5f7c249833ac9ac63a529da66de634ee46efe4957f023162434a1655dba5d5"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
