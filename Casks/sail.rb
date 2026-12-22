cask "sail" do
  version "0.13.0"
  sha256 "7fb37f3e3977319ef0e8705e624ab0e2eed987e7de52c3f410b6970e8581665f"

  url "https://github.com/elsescape/sail/releases/download/v#{version}/Sail-#{version}.dmg"
  name "Sail"
  desc "Multi-tab viewer for Kubernetes clusters"
  homepage "https://github.com/elsescape/sail"

  # Sail installs its own updates; Homebrew leaves it to that.
  auto_updates true
  depends_on macos: :monterey

  app "Sail.app"

  uninstall quit: "com.elsescape.sail"

  zap trash: [
    "~/Library/Application Support/Sail",
    "~/Library/Preferences/com.elsescape.sail.plist",
    "~/Library/Saved Application State/com.elsescape.sail.savedState",
  ]
end
