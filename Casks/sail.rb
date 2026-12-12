cask "sail" do
  version "0.7.0"
  sha256 "8ec49503963216dd0e610007793d64f11bdf9ca16312d056f76ca36c95679d6a"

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
