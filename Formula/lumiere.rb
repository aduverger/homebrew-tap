class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.4/lumiere-v0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "b5932bfb635c5568729a30c6b0d411aaa9033474d9b24b8053d848b23b8032fa"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.4/lumiere-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "518448951f19f5de5acf02dba12bac9d9e94b67159f0da309506efc559cdd1d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.4/lumiere-v0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d422cfeb1a4490ca838476405143e140ebe4fd4e8abd4d529763bafb0f43a04"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.4.4/lumiere-v0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0181f6293be1aa2d245ec7ee08e8e090b834cdcb81da98db5211004887223664"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
