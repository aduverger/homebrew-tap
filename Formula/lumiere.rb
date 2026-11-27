class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.1/lumiere-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "70b9f8b09980a15101c668087a351a437ef6d762322e670da1cf58faa0708232"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.1/lumiere-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "28d5792cf1e1b983f22ab3b1314759213ffd8a8b504384c27566ae09cda8adb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.1/lumiere-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14e916f01ed93dddef0d78a4274f35855dc6cb869537073cdd526f0fec55f978"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.1.1/lumiere-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14ea101b87b00fc66d4780b89ff42edca7352623deac03438f5d584bd947831e"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
