class KinkoCli < Formula
  desc "Zero-knowledge encrypted secret and SSH key vault CLI"
  homepage "https://kinko.gajeroll.com"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.kinko.gajeroll.com/v#{version}/kinko-cli-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "5465ee4151d2c42a1b56fd43c923b699e799e92f3bbe880a0274d0130ad5884c"
    end
    on_intel do
      url "https://releases.kinko.gajeroll.com/v#{version}/kinko-cli-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f4582d885b03917ab37cb5bf1345cc5da5a82dae9512738e953c906665665562"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.kinko.gajeroll.com/v#{version}/kinko-cli-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11af1e56cb5acbcbea90db4a9f6975d02de325bec55682d9ca76a5d11d842633"
    end
    on_intel do
      url "https://releases.kinko.gajeroll.com/v#{version}/kinko-cli-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d94e2a8e44e83f3e43a13cd3c487c537f88cd7b961755e7b0eac059479f3eed"
    end
  end

  def install
    bin.install "kinko"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kinko --version")
  end
end
