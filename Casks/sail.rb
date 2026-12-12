cask "sail" do
  version "0.2.0"
  sha256 "acd4ef0f2d8d0aa7a44bed6e1d29d617faf120c3eb2b9773c9f15c466c6be9f4"

  url "https://github.com/elsescape/sail/releases/download/v#{version}/Sail-#{version}.dmg"
  name "Sail"
  desc "Multi-tab viewer for Kubernetes clusters"
  homepage "https://github.com/elsescape/sail"

  depends_on macos: :monterey

  app "Sail.app"

  uninstall quit: "com.elsescape.sail"

  zap trash: [
    "~/Library/Application Support/Sail",
    "~/Library/Preferences/com.elsescape.sail.plist",
    "~/Library/Saved Application State/com.elsescape.sail.savedState",
  ]
end
