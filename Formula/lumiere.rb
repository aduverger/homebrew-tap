class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.7/lumiere-v0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "756de8318b67616bedfc9127afedc3019c9af5816728b0b2b2ac125e3ecd0e04"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.7/lumiere-v0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "1d6896cc40c780db1d37289a02253a90f97d239cb1ff844597f1a43e3fad55ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.7/lumiere-v0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35ddc0552d85ac9c189175101feb4236cfab415eeec63fd8b7686c1903e86eac"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.2.7/lumiere-v0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "848843720a025bcdc44fb1139113d3c17ea668cc02526af5dea2904b14d9ce89"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
