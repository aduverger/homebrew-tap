class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.8/lumiere-v0.4.8-x86_64-apple-darwin.tar.gz"
      sha256 "ec931790c1569ac550eac05d405c2c4f3480fdb5d7b677d482fc74c8bf3cf502"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.8/lumiere-v0.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "32aa31d08948df13c7bfa47b6c141d2bf2ab7fdb7974560e485e01396b120ee3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.8/lumiere-v0.4.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa1e6e88ee8b4461e054ca7473ad4a38aa42852a92493811ff601a8b61f587ed"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.8/lumiere-v0.4.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43b8d7c3762bb9995c1d2abef4856b698f8b45b0756e0ba950226a89a1b41000"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
