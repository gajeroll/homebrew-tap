class KinkoCli < Formula
  desc "Zero-knowledge encrypted secret and SSH key vault CLI"
  homepage "https://kinko.gajeroll.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.kinko.gajeroll.com/v0.2.0/kinko-cli-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "a65ee574df7d77029d99071731aa09e220a70f0675a11b6c1e966ff5b4621b44"
    end
    on_intel do
      url "https://releases.kinko.gajeroll.com/v0.2.0/kinko-cli-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "23d0f44a0e0eb6ed27d41c00474914195103c50718d8367b0eaa7ee789364ea5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.kinko.gajeroll.com/v0.2.0/kinko-cli-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01856c80ef667dd513ff97f91d77020bd9b80d81f840188b17806a1499d8bb5c"
    end
    on_intel do
      url "https://releases.kinko.gajeroll.com/v0.2.0/kinko-cli-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b2c0d2547ffa5d39737f786c135936f6a3c3e09fcaf29f4599b4297c2d55c1a"
    end
  end

  def install
    bin.install "kinko"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kinko --version")
  end
end
