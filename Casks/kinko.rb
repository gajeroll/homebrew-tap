cask "kinko" do
  version "0.1.0"
  sha256 "26c943e4bd2ac09906d15b5c816b9af19874208d2e8483a47268fd875450d401"

  url "https://releases.kinko.gajeroll.com/v#{version}/Kinko_#{version}_aarch64.dmg",
      verified: "releases.kinko.gajeroll.com/"
  name "Kinko"
  desc "Zero-knowledge encrypted secret and SSH key vault"
  homepage "https://kinko.gajeroll.com"

  livecheck do
    url "https://releases.kinko.gajeroll.com/desktop/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Kinko.app"

  uninstall quit: "com.gajeroll.kinko"

  zap trash: [
    "~/Library/Application Support/com.gajeroll.kinko",
    "~/Library/Caches/com.gajeroll.kinko",
    "~/Library/Preferences/com.gajeroll.kinko.plist",
    "~/Library/Saved Application State/com.gajeroll.kinko.savedState",
  ]
end
