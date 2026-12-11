class Lumiere < Formula
  desc "Review diffs in the terminal and discuss them with your coding agent"
  homepage "https://lumiere.computer"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.1/lumiere-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "8a966798b70c58a5dd74cb8f8d44f890aa4aeee5217a5fcd95c55332040bd70b"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.1/lumiere-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "0d09a3d5b680382a91fefa7b4f9747b0021536201487fb162dee08b33dae10b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.1/lumiere-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3041705c5902069570309ed7f6bcc0585b99e6d05d163c68da5c050ab9db19d1"
    end

    on_arm do
      url "https://github.com/aduverger/lumiere/releases/download/v0.3.1/lumiere-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fec0c1fc2dd45ba8e29bb5e497c708799ad0b89c781a7f35cddf88465036c8f"
    end
  end

  def install
    bin.install "lumiere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumiere --version")
  end
end
