class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.9/lumiere-v0.4.9-x86_64-apple-darwin.tar.gz"
      sha256 "9d1f8f8a3540c0f28b5fb89b2c25ab21857e5c8ecd895c185ce911a1da4e228c"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.9/lumiere-v0.4.9-aarch64-apple-darwin.tar.gz"
      sha256 "a376234394720f420e59b9b302c5982f82218d0be8b387bcd1ab2d8c86b1fe7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.9/lumiere-v0.4.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5cd2a6432862ca21ac10352ac205ea35d79aed974871ff14e8f570e26e2928b"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.9/lumiere-v0.4.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b09695b7761e3ea79055f25b1c52a8dc0a08cf0baa34d8fdbea1c56b85019e1"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
