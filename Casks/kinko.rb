cask "kinko" do
  version "0.2.0"
  sha256 "584f8dec9ca882422651059b2d3e513e52a1e234fedd24e5fff1bd2546dc5a4d"

  url "https://releases.kinko.gajeroll.com/v#{version}/Kinko_#{version}_aarch64.dmg"
  name "Kinko"
  desc "Zero-knowledge encrypted secret and SSH key vault"
  homepage "https://kinko.gajeroll.com/"

  livecheck do
    url "https://releases.kinko.gajeroll.com/desktop/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kinko.app"

  uninstall quit: "com.gajeroll.kinko"

  zap trash: [
    "~/Library/Application Support/com.gajeroll.kinko",
    "~/Library/Caches/com.gajeroll.kinko",
    "~/Library/Preferences/com.gajeroll.kinko.plist",
    "~/Library/Saved Application State/com.gajeroll.kinko.savedState",
  ]
end
