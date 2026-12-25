class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.11"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.11/lumiere-v0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "87b09ccb46f6bea5d94c05e8b2a071ee3d8d55ba0767065cc89db386c7797653"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.11/lumiere-v0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "3fbb78ad2d99b3a9290bdf476635fefbb996dd3e2edaf749fdfe9ca409732966"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.11/lumiere-v0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a7e4633003aa8130ae25afbbbcdf2672b9601b7eada5d2524ff0ff8ada0fb76"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.11/lumiere-v0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af712bfa26a22f1d68646f4a1ad7e94e618519436dc2b17ebb147ccf25c97f77"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
